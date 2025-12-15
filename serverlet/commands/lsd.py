import logging
import asyncio
import json
from protocol import SmartFoxServerProtocol
import models

logger = logging.getLogger(__name__)

async def create_basic_data_response(user_id):
    player = await models.get_player_by_id(user_id)
    stations = await models.get_player_stations(user_id)
    
    station_list = []
    for station in stations:
        station_data = {
            "ID": station['id'],
            "X": station['x'],
            "Y": station['y'],
            "OID": station['owner_id'],
            "SN": station['name'],
            "L": station['level'],
            "SPS": station['station_planet_skin'],
            "T": station['station_type'],
            "F": 0,
            "BN": station['name'],
            "PID": station['player_id'],
            "SID": station['id']
        }
        station_list.append(station_data)

    data = {
        "gpi": {
            "UID": player['id'],
            "PID": player['id'],
            "PN": player['username'],
            "E": player['email'],
            "V": True,
            "PU": False
        },
        "gcu": {
            "P": player['premium']
        },
        "gxp": {
            "XP": player['xp'],
            "LVL": player['level'],
            "XPFCL": 0,
            "XPTNL": 100 * player['level']
        },
        "gsl": {
            "S": station_list
        }
    }
    return json.dumps(data)

async def handle(params, room_id, session, ws=None):
    logger.info(f"Force startup data command received")
    user_id = session.get('user_id', 1)

    player = await models.get_player_by_id(user_id)
    if not player:
        logger.warning(f"Player not found for user_id: {user_id}")
        response_gbd = SmartFoxServerProtocol.create_extension_response(
            'gbd', room_id, 2, []
        ) + '\x00'
        logger.info(f"Sending gbd response with error code 2 (PLAYER_NOT_FOUND)")
        if ws:
            await ws.send_bytes(response_gbd.encode('utf-8'))
        return None

    response_lsd = SmartFoxServerProtocol.create_extension_response(
        'lsd', room_id, 0, []
    ) + '\x00'
    logger.info(f"Sending lsd response (error code 0)")
    if ws:
        await ws.send_bytes(response_lsd.encode('utf-8'))

    await asyncio.sleep(0.1)

    basic_data_json = await create_basic_data_response(user_id)
    response_gbd = SmartFoxServerProtocol.create_extension_response(
        'gbd', room_id, 0, [basic_data_json]
    ) + '\x00'
    logger.info(f"Sending gbd response with basic data for user: {user_id}")
    if ws:
        await ws.send_bytes(response_gbd.encode('utf-8'))

    return None
