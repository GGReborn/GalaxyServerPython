import logging
import json
from protocol import SmartFoxServerProtocol
import models

logger = logging.getLogger(__name__)

async def handle(params, room_id, session, ws=None):
    logger.info(f"Set faction command received with params: {params}")
    faction_id = 0
    if params:
        faction_id = int(params[0]) if params[0].isdigit() else 0
        
        user_id = session.get('user_id')
        if user_id:
            await models.update_player_faction(user_id, faction_id)
        
        session['faction_id'] = faction_id
        logger.info(f"Faction set to: {faction_id}")
    faction_response = json.dumps({"FID": faction_id})
    response = SmartFoxServerProtocol.create_extension_response(
        'lpf', room_id, 0, [faction_response]
    ) + '\x00'
    logger.info(f"Sending lpf response")
    return response.encode('utf-8')
