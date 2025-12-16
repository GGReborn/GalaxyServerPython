import logging
import json
from protocol import SmartFoxServerProtocol

logger = logging.getLogger(__name__)

async def handle(params, room_id, session, ws=None):
    logger.info(f"List spaceports command received")
    
    spaceports_data = []
    
    response_data = json.dumps(spaceports_data)
    response = SmartFoxServerProtocol.create_extension_response(
        'spp', room_id, 0, [response_data]
    ) + '\x00'
    logger.info(f"Sending spp response with empty spaceport list")
    return response.encode('utf-8')
