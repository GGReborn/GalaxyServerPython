import logging
import json
from protocol import SmartFoxServerProtocol
import models

logger = logging.getLogger(__name__)

async def handle(params, room_id, session, ws=None):
    logger.info(f"Get XP command received")
    user_id = session.get('user_id', 1)
    
    player = await models.get_player_by_id(user_id)
    if not player:
        logger.warning(f"Player not found for user_id: {user_id}")
        response = SmartFoxServerProtocol.create_extension_response(
            'gxp', room_id, 4, []
        ) + '\x00'
        return response.encode('utf-8')
    
    xp = player.get('xp', 0)
    level = player.get('level', 1)
    
    xp_current_level = 0
    xp_to_next_level = 100 * level
    
    gxp_data = {
        "XP": xp,
        "LVL": level,
        "XPFCL": xp_current_level,
        "XPTNL": xp_to_next_level
    }
    
    gxp_json = json.dumps(gxp_data)
    response = SmartFoxServerProtocol.create_extension_response(
        'gxp', room_id, 0, [gxp_json]
    ) + '\x00'
    logger.info(f"Sending gxp response: Level={level}, XP={xp}")
    return response.encode('utf-8')
