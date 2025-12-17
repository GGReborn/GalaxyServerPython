import logging
import json
import time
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
                
                current_time = int(time.time())
                shield_duration = 72 * 3600
                shield_end_time = current_time + shield_duration
                
                station_id = await models.create_station(user_id, f"{username}'s Station", user_id, shield_end_time=shield_end_time)
                await models.create_station_resources(station_id)
                
                await models.create_building_ground(station_id, 200, 1, 200, 200, 0) # Galaxy
                
                await models.create_building(station_id, 15000, 1, 205, 221, 0, 1) # Portal
                await models.create_building(station_id, 14000, 2, 202, 210, 0, 1) # Hq
                await models.create_building(station_id, 13000, 3, 200, 221, 0, 1) # Unit
                await models.create_building(station_id, 10015, 4, 205, 199, 0, 1) # Silicon
                await models.create_building(station_id, 10000, 5, 200, 200, 0, 1) # Titan
                await models.create_building(station_id, 11000, 6, 200, 210, 0, 1) # Laser
                await models.create_building(station_id, 11000, 7, 207, 210, 0, 1) # Laser
                
                logger.info(f"New player created with tutorial_step=0: {username} (ID: {user_id})")
                logger.info(f"Created ground (WID 200) at (200,200), HQ (WID 14000) at (202,210)")
                logger.info(f"Created 2 Habitat modules (WID 11000) at (200,210) and (207,210)")
                logger.info(f"Set 72-hour shield protection until timestamp {shield_end_time}")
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