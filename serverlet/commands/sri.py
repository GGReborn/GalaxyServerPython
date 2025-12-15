import logging
import json
from protocol import SmartFoxServerProtocol

logger = logging.getLogger(__name__)

async def handle(params, room_id, session, ws=None):
    logger.info(f"Show researched items command received")
    research_data = json.dumps({
        "RIs": [],
        "UIs": []
    })
    response = SmartFoxServerProtocol.create_extension_response(
        'sri', room_id, 0, [research_data]
    ) + '\x00'
    logger.info(f"Sending sri response")
    return response.encode('utf-8')
