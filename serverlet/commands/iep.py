import logging
import json
from protocol import SmartFoxServerProtocol

logger = logging.getLogger(__name__)

async def handle(params, room_id, session, ws=None):
    logger.info(f"Ingame event progress command received")
    
    event_data = {
        "E": []
    }
    
    response_data = json.dumps(event_data)
    response = SmartFoxServerProtocol.create_extension_response(
        'iep', room_id, 0, [response_data]
    ) + '\x00'
    logger.info(f"Sending iep response with empty events")
    return response.encode('utf-8')
