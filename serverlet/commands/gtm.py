import logging
import time
from protocol import SmartFoxServerProtocol

logger = logging.getLogger(__name__)

async def handle(params, room_id, session, ws=None):
    logger.info(f"Get time to midnight command received")
    now = time.time()
    midnight = (int(now / 86400) + 1) * 86400
    seconds_to_midnight = int(midnight - now)
    response = SmartFoxServerProtocol.create_extension_response(
        'gtm', room_id, 0, [str(seconds_to_midnight)]
    ) + '\x00'
    logger.info(f"Sending gtm response: {seconds_to_midnight} seconds")
    return response.encode('utf-8')
