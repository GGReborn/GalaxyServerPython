import logging
import json
from protocol import SmartFoxServerProtocol

logger = logging.getLogger(__name__)

async def handle(params, room_id, session, ws=None):
    logger.info(f"Show messages command received")
    
    messages_data = []
    
    response_data = json.dumps(messages_data)
    response = SmartFoxServerProtocol.create_extension_response(
        'sne', room_id, 0, [response_data]
    ) + '\x00'
    logger.info(f"Sending sne response with empty message list")
    return response.encode('utf-8')
