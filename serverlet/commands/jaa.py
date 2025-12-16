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
    
    owner_id = station['owner_id']
    owner = await models.get_player_by_id(owner_id)
    if not owner:
        owner = {
            'id': owner_id,
            'username': username,
            'level': 1,
            'rank': 0,
            'honor': 0,
            'activity_points': 0,
            'fame_points': 0,
            'num_friends': 0,
            'current_honor': 0.0,
            'medals_gold': 0,
            'medals_silver': 0,
            'medals_bronze': 0,
            'faction_id': faction_id
        }
    
    resources = await models.get_station_resources(station_id)
    if not resources:
        resources = {
            'metal': 9,
            'energy': 1,
            'zetium': 9,
            'kolloxit': 0,
            'iridium': 0,
            'shield': 0
        }
    
    building_grounds = await models.get_station_grounds(station_id)
    
    if not building_grounds:
        logger.warning(f"No building grounds found for station {station_id}, creating default ground")
        next_oid = await models.get_next_building_oid(station_id)
        await models.create_building_ground(station_id, 200, next_oid, 200, 200, 0)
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
    
    player = await models.get_player_by_id(owner_id)
    tutorial_step = player.get('tutorial_step', 0) if player else 0
    
    oidl = await models.build_construction_slots_oidl(construction_queue, tutorial_step)
    
    
    import time
    current_time = int(time.time())
    shield_end_time = station.get('shield_end_time', 0)
    shield_seconds = max(0, shield_end_time - current_time)
    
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
                "SPS": shield_seconds,
                "T": station['station_type']
            },
            "O": {
                "OID": owner['id'],
                "N": owner['username'],
                "L": owner.get('level', 1),
                "R": owner.get('rank', 0),
                "H": owner.get('honor', 0),
                "PA": owner.get('activity_points', 0),
                "CF": owner.get('fame_points', 0),
                "BA": owner.get('num_friends', 0),
                "AID": -1,
                "AR": 0,
                "AN": "",
                "ACF": 0,
                "F": owner.get('faction_id', 0),
                "CH": float(owner.get('current_honor', 0.0)),
                "MC": [
                    owner.get('medals_gold', 0),
                    owner.get('medals_silver', 0),
                    owner.get('medals_bronze', 0)
                ],
                "SP": []
            },
            "BD": bd_list,
            "BG": bg_list,
            "stl": {
                "TL": station.get('tech_level', 0)
            },
            "S": {
                "SPS": shield_seconds
            },
            "scl": {
                "OIDL": oidl
            }
        },
        "grc": {
            "SID": station_id,
            "T": resources['metal'],
            "S": resources['zetium'],
            "E": resources['energy'],
            "P": resources.get('population_in_use', 0)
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