import logging
import json
from protocol import SmartFoxServerProtocol
import models

logger = logging.getLogger(__name__)

async def handle(params, room_id, session, ws=None):
    logger.info(f"Level up command received")
    user_id = session.get('user_id', 1)
    
    player = await models.get_player_by_id(user_id)
    if not player:
        logger.warning(f"Player not found for user_id: {user_id}")
        response = SmartFoxServerProtocol.create_extension_response(
            'glu', room_id, 4, []
        ) + '\x00'
        return response.encode('utf-8')
    
    level = player.get('level', 1)
    
    glu_data = {
        "L": level
    }
    
    glu_json = json.dumps(glu_data)
    response = SmartFoxServerProtocol.create_extension_response(
        'glu', room_id, 0, [glu_json]
    ) + '\x00'
    logger.info(f"Sending glu response: Level={level}")
    return response.encode('utf-8')
