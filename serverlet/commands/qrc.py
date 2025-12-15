import logging
import json
from protocol import SmartFoxServerProtocol
import models

logger = logging.getLogger(__name__)

async def handle(params, room_id, session, ws=None):
    logger.info(f"Quest reward confirmed command received with params: {params}")
    user_id = session.get('user_id', 1)
    
    quest_id = 0
    if params:
        try:
            quest_data = json.loads(params[0])
            quest_id = quest_data.get('QID', 0)
        except:
            pass
    
    logger.info(f"Confirming quest {quest_id} reward for user {user_id}")
    
    player = await models.get_player_by_id(user_id)
    current_tutorial_step = player.get('tutorial_step', 0) if player else 0
    
    if current_tutorial_step < 17 and current_tutorial_step >= 0:
        new_step = current_tutorial_step + 1
        await models.update_player_tutorial_step(user_id, new_step)
        logger.info(f"Tutorial quest reward: advanced step from {current_tutorial_step} to {new_step}")
    
    qrc_data = {
        "QID": quest_id,
        "R": []
    }
    
    qrc_json = json.dumps(qrc_data)
    response = SmartFoxServerProtocol.create_extension_response(
        'qrc', room_id, 0, [qrc_json]
    ) + '\x00'
    return response.encode('utf-8')
