import logging
import json
from protocol import SmartFoxServerProtocol

logger = logging.getLogger(__name__)

async def handle(params, room_id, session, ws=None):
    logger.info(f"Show research progress command received")
    
    research_progress = {
        "WID": 0,
        "PIS": 0,
        "RIS": 0
    }
    
    response_data = json.dumps(research_progress)
    response = SmartFoxServerProtocol.create_extension_response(
        'srp', room_id, 0, [response_data]
    ) + '\x00'
    logger.info(f"Sending srp response with no research in progress")
    return response.encode('utf-8')
