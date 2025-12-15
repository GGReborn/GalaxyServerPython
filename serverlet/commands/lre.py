import logging
import json
from protocol import SmartFoxServerProtocol
import models

logger = logging.getLogger(__name__)

async def handle(params, room_id, session, ws=None):
    logger.info(f"Register/Login extension command received with params: {params}")

    if params:
        try:
            user_data = json.loads(params[0])
            username = user_data.get('NAME', user_data.get('MAIL', 'Guest').split('@')[0])
            email = user_data.get('MAIL', f'{username}@galaxy.local')
            password = user_data.get('PW', '')

            player = await models.get_player_by_username(username)
            if not player:
                logger.info(f"Creating new player: {username}")
                user_id = await models.create_player(username, email, password, tutorial_step=0)
                
                station_id = await models.create_station(user_id, f"{username}'s Station", user_id)
                await models.create_station_resources(station_id)
                
                # Create HQ ground (WID 200 from items.xml) and HQ building (WID 14000 level 1)
                await models.create_building_ground(station_id, 200, 1, 200, 200, 0)
                await models.create_building(station_id, 14000, 1, 200, 200, 0, 1)
                
                # Create empty ground for tutorial (WID 201)
                await models.create_building_ground(station_id, 201, 2, 200, 209, 0)
                
                logger.info(f"New player created with tutorial_step=0: {username} (ID: {user_id})")
                logger.info(f"Created HQ (WID 14000) on ground 200, empty ground 201 for tutorial")
            else:
                logger.info(f"Player already exists: {username}")
                user_id = player['id']
            
            session['username'] = username
            session['user_id'] = user_id
            session['email'] = email

            logger.info(f"Registration data - Username: {username}, Email: {email}, UserID: {user_id}")
        except Exception as e:
            logger.error(f"Error parsing lre data: {e}")
            username = session.get('username', 'Guest')
            email = f'{username}@galaxy.local'
            user_id = session.get('user_id', 1)
    else:
        username = session.get('username', 'Guest')
        email = f'{username}@galaxy.local'
        user_id = session.get('user_id', 1)

    gpi_data = {
        "UID": user_id,
        "PID": user_id,
        "PN": username,
        "E": email,
        "V": True,
        "PU": False
    }

    gpi_json = json.dumps(gpi_data)
    response = SmartFoxServerProtocol.create_extension_response(
        'lre', room_id, 0, [gpi_json]
    ) + '\x00'
    logger.info(f"Sending lre response with user data for: {username}")
    return response.encode('utf-8')