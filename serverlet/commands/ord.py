import logging
import json
import time
from protocol import SmartFoxServerProtocol
from models import get_online_time_reward, create_online_time_reward

logger = logging.getLogger(__name__)

ONLINE_TIME_REWARD_STEPS = [
    {'wodID': 73000, 'time': 300},
    {'wodID': 73001, 'time': 600},
    {'wodID': 73002, 'time': 900},
    {'wodID': 73003, 'time': 1800},
    {'wodID': 73004, 'time': 2700},
    {'wodID': 73005, 'time': 3600},
    {'wodID': 73006, 'time': 4500},
    {'wodID': 73007, 'time': 5400},
    {'wodID': 73008, 'time': 6300},
]

async def handle(params, room_id, session, ws=None):
    logger.info(f"Online time reward data command received")
    
    player_id = session.get('user_id')
    if not player_id:
        logger.warning("No player_id in session for ord command")
        error_code = 1
        response = SmartFoxServerProtocol.create_extension_response(
            'ord', room_id, error_code, []
        ) + '\x00'
        return response.encode('utf-8')
    
    current_time = int(time.time())
    reward = await get_online_time_reward(player_id)
    
    if reward:
        current_step = reward['current_step']
        time_elapsed = current_time - reward['last_updated']
        time_left = max(0, reward['time_left_seconds'] - time_elapsed)
        is_ready = time_left <= 0 or reward['is_ready']
        
        if is_ready and current_step < len(ONLINE_TIME_REWARD_STEPS):
            current_step += 1
            if current_step <= len(ONLINE_TIME_REWARD_STEPS):
                time_left = ONLINE_TIME_REWARD_STEPS[current_step - 1]['time']
                is_ready = False
    else:
        current_step = 1
        time_left = ONLINE_TIME_REWARD_STEPS[0]['time']
        is_ready = False
    
    if current_step > len(ONLINE_TIME_REWARD_STEPS):
        logger.info("No more online time rewards available")
        error_code = 99
        response = SmartFoxServerProtocol.create_extension_response(
            'ord', room_id, error_code, []
        ) + '\x00'
        return response.encode('utf-8')
    
    wod_id = ONLINE_TIME_REWARD_STEPS[current_step - 1]['wodID']
    
    await create_online_time_reward(
        player_id=player_id,
        current_step=current_step,
        time_left_seconds=time_left,
        is_ready=is_ready,
        last_updated=current_time
    )
    
    reward_data = {
        "OTWI": wod_id,
        "TLS": time_left,
        "IR": "true" if is_ready else "false"
    }
    
    response_data = json.dumps(reward_data)
    response = SmartFoxServerProtocol.create_extension_response(
        'ord', room_id, 0, [response_data]
    ) + '\x00'
    logger.info(f"Sending ord response with reward data: {reward_data}")
    return response.encode('utf-8')
