import logging
import json
from protocol import SmartFoxServerProtocol
import models

logger = logging.getLogger(__name__)

async def handle(params, room_id, session, ws=None):
    logger.info(f"Tutorial step done command received with params: {params}")
    user_id = session.get('user_id', 1)
    
    current_step = 0
    if params:
        try:
            step_data = json.loads(params[0])
            current_step = step_data.get('S', 0)
        except:
            pass
    
    next_step = current_step + 1
    
    await models.update_player_tutorial_step(user_id, next_step)
    logger.info(f"Tutorial step updated from {current_step} to {next_step}")
    
    tsd_response = SmartFoxServerProtocol.create_extension_response(
        'tsd', room_id, 0, []
    ) + '\x00'
    
    if ws:
        await ws.send_bytes(tsd_response.encode('utf-8'))
        
        tcs_data = {"S": next_step}
        tcs_json = json.dumps(tcs_data)
        tcs_response = SmartFoxServerProtocol.create_extension_response(
            'tcs', room_id, 0, [tcs_json]
        ) + '\x00'
        await ws.send_bytes(tcs_response.encode('utf-8'))
        logger.info(f"TSD - Sent TCS with next step: {next_step}")
    
    return tsd_response.encode('utf-8')