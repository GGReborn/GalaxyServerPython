import logging
import json
from protocol import SmartFoxServerProtocol

logger = logging.getLogger(__name__)

async def handle(params, room_id, session, ws=None):
    logger.info(f"Show bought modules command received")
    
    modules_bought = []
    
    response_data = json.dumps(modules_bought)
    response = SmartFoxServerProtocol.create_extension_response(
        'sbm', room_id, 0, [response_data]
    ) + '\x00'
    logger.info(f"Sending sbm response with modules: {modules_bought}")
    return response.encode('utf-8')
