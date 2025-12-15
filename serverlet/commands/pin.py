import logging
from protocol import SmartFoxServerProtocol

logger = logging.getLogger(__name__)

async def handle(params, room_id, session, ws=None):
    logger.info(f"Ping command received")
    response = SmartFoxServerProtocol.create_extension_response(
        'pin', room_id, 0, []
    ) + '\x00'
    return response.encode('utf-8')
