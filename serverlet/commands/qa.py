import logging
import json
from protocol import SmartFoxServerProtocol
import models

logger = logging.getLogger(__name__)

async def handle(params, room_id, session, ws=None):
    logger.info(f"Quest activate command received with params: {params}")
    user_id = session.get('user_id', 1)
    
    quest_id = 0
    if params:
        try:
            quest_data = json.loads(params[0])
            quest_id = quest_data.get('QID', 0)
        except:
            pass
    
    logger.info(f"Activating quest {quest_id} for user {user_id}")
    
    response = SmartFoxServerProtocol.create_extension_response(
        'qa', room_id, 0, []
    ) + '\x00'
    return response.encode('utf-8')
