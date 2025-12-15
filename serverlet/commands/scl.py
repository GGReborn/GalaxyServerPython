import logging
import json
from protocol import SmartFoxServerProtocol

logger = logging.getLogger(__name__)

async def handle(params, room_id, session, ws=None):
    logger.info(f"Show construction list command received")
    construction_list = json.dumps({
        "SL": [],
        "MS": 3,
        "CS": 0
    })
    response = SmartFoxServerProtocol.create_extension_response(
        'scl', room_id, 0, [construction_list]
    ) + '\x00'
    logger.info(f"Sending scl response")
    return response.encode('utf-8')
