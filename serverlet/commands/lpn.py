import logging
from protocol import SmartFoxServerProtocol

logger = logging.getLogger(__name__)

async def handle(params, room_id, session, ws=None):
    logger.info(f"Set player name command received with params: {params}")
    if params:
        new_name = params[0]
        session['username'] = new_name
        logger.info(f"Player name set to: {new_name}")
    response = SmartFoxServerProtocol.create_extension_response(
        'lpn', room_id, 0, []
    ) + '\x00'
    logger.info(f"Sending lpn response")
    return response.encode('utf-8')
