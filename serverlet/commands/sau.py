import logging
import json
from protocol import SmartFoxServerProtocol

logger = logging.getLogger(__name__)

async def handle(params, room_id, session, ws=None):
    logger.info(f"Show all units command received")
    units_data = json.dumps({
        "U": []
    })
    response = SmartFoxServerProtocol.create_extension_response(
        'sau', room_id, 0, [units_data]
    ) + '\x00'
    logger.info(f"Sending sau response")
    return response.encode('utf-8')
