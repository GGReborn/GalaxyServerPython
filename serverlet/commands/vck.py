import logging
from protocol import SmartFoxServerProtocol

logger = logging.getLogger(__name__)

DEFAULT_GAME_VERSION = '456'

async def handle(params, room_id, session, ws=None):
    logger.info(f"Version check extension command received")
    version = params[0] if params else DEFAULT_GAME_VERSION
    response = SmartFoxServerProtocol.create_extension_response(
        'vck', room_id, 0, [version]
    ) + '\x00'
    logger.info(f"Sending version check response for version: {version}")
    return response.encode('utf-8')
