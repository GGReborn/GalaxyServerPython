import logging
import json
from protocol import SmartFoxServerProtocol
import models

logger = logging.getLogger(__name__)

async def handle(params, room_id, session, ws=None):
    logger.info(f"Get player identity command received")
    user_id = session.get('user_id', 1)
    
    player = await models.get_player_by_id(user_id)
    if not player:
        username = session.get('username', 'Guest')
        email = f'{username.lower()}@galaxy.local'
        email_validated = False
        is_pay_user = False
    else:
        username = player['username']
        email = player['email']
        email_validated = player.get('email_validated', False)
        is_pay_user = player.get('is_pay_user', False)
    
    gpi_data = {
        "UID": user_id,
        "PID": user_id,
        "PN": username,
        "E": email,
        "V": email_validated,
        "PU": is_pay_user
    }
    gpi_json = json.dumps(gpi_data)
    response = SmartFoxServerProtocol.create_extension_response(
        'gpi', room_id, 0, [gpi_json]
    ) + '\x00'
    logger.info(f"Sending gpi response")
    return response.encode('utf-8')
