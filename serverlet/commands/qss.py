import logging
import json
from protocol import SmartFoxServerProtocol
import models

logger = logging.getLogger(__name__)

async def handle(params, room_id, session, ws=None):
    logger.info(f"QSS - Show startup quests command received")
    user_id = session.get('user_id', 1)
    
    tutorial_step = 0
    
    try:
        player = await models.get_player_by_id(user_id)
        if player:
            tutorial_step = player.get('tutorial_step')
            if tutorial_step is None:
                tutorial_step = 0
                await models.update_player_tutorial_step(user_id, 0)
                logger.info(f"QSS - Player {user_id} had NULL tutorial_step, set to 0")
            else:
                logger.info(f"QSS - Player {user_id} tutorial_step retrieved: {tutorial_step}")
        else:
            tutorial_step = 0
            logger.warning(f"QSS - Player {user_id} not found, defaulting tutorial_step to 0")
    except Exception as e:
        logger.error(f"QSS - Error retrieving player data: {e}")
        tutorial_step = 0
    
    qss_data = {
        "RQ": [],
        "QTA": [],
        "DQ": [],
        "DDQ": [],
        "tcs": {
            "S": tutorial_step
        }
    }
    
    qss_json = json.dumps(qss_data)
    logger.info(f"QSS - Response JSON: {qss_json}")
    logger.info(f"QSS - Tutorial step in response: tcs.S={tutorial_step}")
    
    response = SmartFoxServerProtocol.create_extension_response(
        'qss', room_id, 0, [qss_json]
    ) + '\x00'
    logger.info(f"QSS - Response sent successfully")
    return response.encode('utf-8')