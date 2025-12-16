import logging
import json
from protocol import SmartFoxServerProtocol

logger = logging.getLogger(__name__)

async def handle(params, room_id, session, ws=None):
    logger.info(f"Portal warp data command received")
    
    portal_data = {}
    
    response_data = json.dumps(portal_data)
    response = SmartFoxServerProtocol.create_extension_response(
        'pwd', room_id, 0, [response_data]
    ) + '\x00'
    logger.info(f"Sending pwd response")
    return response.encode('utf-8')
