import logging
import json
from protocol import SmartFoxServerProtocol

logger = logging.getLogger(__name__)

async def handle(params, room_id, session, ws=None):
    logger.info(f"Config features list command received")
    
    features_data = {
        "L": []
    }
    
    response_data = json.dumps(features_data)
    response = SmartFoxServerProtocol.create_extension_response(
        'cfl', room_id, 0, [response_data]
    ) + '\x00'
    logger.info(f"Sending cfl response with empty features list")
    return response.encode('utf-8')
