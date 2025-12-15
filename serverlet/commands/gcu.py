import logging
import json
from protocol import SmartFoxServerProtocol
import models

logger = logging.getLogger(__name__)

async def handle(params, room_id, session, ws=None):
    logger.info(f"Get currency command received")
    user_id = session.get('user_id', 1)
    
    player = await models.get_player_by_id(user_id)
    if not player:
        logger.warning(f"Player not found for user_id: {user_id}")
        response = SmartFoxServerProtocol.create_extension_response(
            'gcu', room_id, 4, []
        ) + '\x00'
        return response.encode('utf-8')
    
    premium = player.get('premium', 50)
    
    gcu_data = {
        "P": premium
    }
    
    gcu_json = json.dumps(gcu_data)
    response = SmartFoxServerProtocol.create_extension_response(
        'gcu', room_id, 0, [gcu_json]
    ) + '\x00'
    logger.info(f"Sending gcu response: Premium={premium}")
    return response.encode('utf-8')
