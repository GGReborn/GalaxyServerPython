import logging
import json
from protocol import SmartFoxServerProtocol

logger = logging.getLogger(__name__)

async def handle(params, room_id, session, ws=None):
    logger.info(f"Global inventory get command received")
    
    inventory_data = {
        "AS": 5,
        "IL": []
    }
    
    response_data = json.dumps(inventory_data)
    response = SmartFoxServerProtocol.create_extension_response(
        'gig', room_id, 0, [response_data]
    ) + '\x00'
    logger.info(f"Sending gig response with empty inventory")
    return response.encode('utf-8')
