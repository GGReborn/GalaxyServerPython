import logging
import time
import json
from protocol import SmartFoxServerProtocol

logger = logging.getLogger(__name__)

async def handle(params, room_id, session, ws=None):
    logger.info(f"Get time to midnight command received")
    now = time.time()
    midnight = (int(now / 86400) + 1) * 86400
    seconds_to_midnight = int(midnight - now)
    gtm_data = json.dumps({"S": seconds_to_midnight})
    response = SmartFoxServerProtocol.create_extension_response(
        'gtm', room_id, 0, [gtm_data]
    ) + '\x00'
    logger.info(f"Sending gtm response: {seconds_to_midnight} seconds")
    return response.encode('utf-8')
