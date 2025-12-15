import logging
import json
import asyncio
from protocol import SmartFoxServerProtocol
import models

logger = logging.getLogger(__name__)

async def handle(params, room_id, session, ws=None):
    logger.info(f"Join station command received with params: {params}")
    
    username = session.get('username', 'Guest')
    user_id = session.get('user_id', 1)
    faction_id = session.get('faction_id', 0)
    
    station_id = 1
    if params:
        try:
            join_data = json.loads(params[0])
            station_id = join_data.get('SID', 1)
        except:
            pass
    
    station = await models.get_station_by_id(station_id)
    if not station:
        stations = await models.get_player_stations(user_id)
        if stations:
            station = stations[0]
            station_id = station['id']
        else:
            logger.error(f"No station found for user {user_id}")
            return None
    
    resources = await models.get_station_resources(station_id)
    if not resources:
        resources = {
            'metal': 10000,
            'energy': 10000,
            'zetium': 10000,
            'kolloxit': 0,
            'iridium': 0,
            'shield': 0
        }
    
    building_grounds = await models.get_station_grounds(station_id)
    bg_list = []
    for bg in building_grounds:
        bg_list.append({
            "WID": bg['wid'],
            "OID": bg['oid'],
            "X": bg['x'],
            "Y": bg['y'],
            "R": bg['r']
        })
    
    buildings = await models.get_station_buildings(station_id)
    bd_list = []
    for building in buildings:
        bd_list.append({
            "WID": building['wid'],
            "OID": building['oid'],
            "X": building['x'],
            "Y": building['y'],
            "R": building['r'],
            "L": building['level'],
            "HP": building['hp']
        })
    
    construction_queue = await models.get_construction_queue(station_id)
    sl_list = []
    for item in construction_queue:
        sl_list.append({
            "WID": item['wid'],
            "SLOT": item['slot'],
            "ET": item['end_time'],
            "CT": item['start_time']
        })
    
    station_data = {
        "T": station['station_type'],
        "gst": {
            "S": {
                "ID": station['id'],
                "X": station['x'],
                "Y": station['y'],
                "OID": station['owner_id'],
                "SN": station['name'],
                "L": station['level'],
                "SPS": station['station_planet_skin'],
                "T": station['station_type']
            },
            "O": {
                "PID": user_id,
                "PN": username,
                "F": faction_id,
                "A": 0,
                "AI": 0,
                "AN": ""
            },
            "BD": bd_list,
            "BG": bg_list,
            "stl": {
                "TL": 1
            },
            "S": {
                "SPS": station['station_planet_skin']
            },
            "scl": {
                "SL": sl_list
            }
        },
        "grc": {
            "M": resources['metal'],
            "E": resources['energy'],
            "X": resources['zetium'],
            "K": resources['kolloxit'],
            "I": resources['iridium'],
            "SH": resources['shield']
        }
    }

    session['current_station_id'] = station_id

    station_json = json.dumps(station_data)
    response = SmartFoxServerProtocol.create_extension_response(
        'jaa', room_id, 0, [station_json]
    ) + '\x00'
    logger.info(f"Sending join station response for user: {username}, station: {station_id}")
    logger.info(f"JAA - Station owner: {station['owner_id']}, Current user: {user_id}")
    
    if ws:
        await ws.send_bytes(response.encode('utf-8'))
        
        if station['owner_id'] == user_id:
            logger.info(f"JAA - This is user's station, will send QSS after delay")
            asyncio.create_task(_send_qss_delayed(ws, room_id, user_id, session))
    
    return response.encode('utf-8')

async def _send_qss_delayed(ws, room_id, user_id, session):
    """Send QSS after a short delay to allow client to process JAA"""
    try:
        await asyncio.sleep(0.5)
        
        player = await models.get_player_by_id(user_id)
        tutorial_step = 0
        
        if player:
            tutorial_step = player.get('tutorial_step')
            if tutorial_step is None:
                tutorial_step = 0
                await models.update_player_tutorial_step(user_id, 0)
        
        logger.info(f"JAA - Sending delayed QSS with tutorial_step={tutorial_step}")
        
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
        qss_response = SmartFoxServerProtocol.create_extension_response(
            'qss', room_id, 0, [qss_json]
        ) + '\x00'
        
        await ws.send_bytes(qss_response.encode('utf-8'))
        logger.info(f"JAA - Delayed QSS sent successfully")
        
    except Exception as e:
        logger.error(f"JAA - Error sending delayed QSS: {e}")