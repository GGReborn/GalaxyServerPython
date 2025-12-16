import logging
import json
from protocol import SmartFoxServerProtocol

logger = logging.getLogger(__name__)

async def handle(params, room_id, session, ws=None):
    logger.info(f"Ammo show command received")
    
    ammo_data = {
        "AD": [],
        "AAR": [],
        "ASS": []
    }
    
    response_data = json.dumps(ammo_data)
    response = SmartFoxServerProtocol.create_extension_response(
        'ams', room_id, 0, [response_data]
    ) + '\x00'
    logger.info(f"Sending ams response with empty ammo data")
    return response.encode('utf-8')
