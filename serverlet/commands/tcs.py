import logging
import json
from protocol import SmartFoxServerProtocol
import models

logger = logging.getLogger(__name__)

async def handle(params, room_id, session, ws=None):
    logger.info(f"Tutorial current step command received")
    user_id = session.get('user_id', 1)
    
    player = await models.get_player_by_id(user_id)
    if not player:
        tutorial_step = 0
    else:
        tutorial_step = player.get('tutorial_step')
        if tutorial_step is None:
            tutorial_step = 0
            await models.update_player_tutorial_step(user_id, 0)
            logger.info(f"Player {user_id} had NULL tutorial_step, set to 0")
    
    tcs_data = {
        "S": tutorial_step
    }
    tcs_json = json.dumps(tcs_data)
    response = SmartFoxServerProtocol.create_extension_response(
        'tcs', room_id, 0, [tcs_json]
    ) + '\x00'
    logger.info(f"Sending tutorial current step: {tutorial_step}")
    return response.encode('utf-8')
