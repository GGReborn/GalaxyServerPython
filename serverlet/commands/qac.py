import logging
import json
from protocol import SmartFoxServerProtocol
import models

logger = logging.getLogger(__name__)

async def handle(params, room_id, session, ws=None):
    logger.info(f"Quest accomplished command received with params: {params}")
    user_id = session.get('user_id', 1)
    
    quest_id = 0
    if params:
        try:
            quest_data = json.loads(params[0])
            quest_id = quest_data.get('QID', 0)
        except:
            pass
    
    logger.info(f"Quest {quest_id} accomplished for user {user_id}")
    
    qac_data = {
        "QID": quest_id
    }
    
    qac_json = json.dumps(qac_data)
    response = SmartFoxServerProtocol.create_extension_response(
        'qac', room_id, 0, [qac_json]
    ) + '\x00'
    return response.encode('utf-8')
