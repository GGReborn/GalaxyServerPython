import logging
import json
from protocol import SmartFoxServerProtocol

logger = logging.getLogger(__name__)

async def handle(params, room_id, session, ws=None):
    logger.info(f"Honor past cycles command received")
    
    cycles_data = {
        "C": 0
    }
    
    response_data = json.dumps(cycles_data)
    response = SmartFoxServerProtocol.create_extension_response(
        'hpc', room_id, 0, [response_data]
    ) + '\x00'
    logger.info(f"Sending hpc response with 0 past cycles")
    return response.encode('utf-8')
