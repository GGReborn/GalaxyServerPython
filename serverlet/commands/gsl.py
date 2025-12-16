import logging
import json
import time
from protocol import SmartFoxServerProtocol
import models

logger = logging.getLogger(__name__)

async def handle(params, room_id, session, ws=None):
    logger.info(f"Get station list command received")
    username = session.get('username', 'Guest')
    user_id = session.get('user_id', 1)
    
    stations = await models.get_player_stations(user_id)
    
    current_time = int(time.time())
    station_list_items = []
    for station in stations:
        shield_end_time = station.get('shield_end_time', 0)
        shield_seconds = max(0, shield_end_time - current_time)
        
        station_data = {
            "ID": station['id'],
            "X": station['x'],
            "Y": station['y'],
            "OID": station['owner_id'],
            "SN": station['name'],
            "L": station['level'],
            "SPS": shield_seconds,
            "T": station['station_type']
        }
        station_list_items.append(station_data)
    
    station_list = json.dumps({
        "S": station_list_items
    })
    response = SmartFoxServerProtocol.create_extension_response(
        'gsl', room_id, 0, [station_list]
    ) + '\x00'
    logger.info(f"Sending gsl response")
    return response.encode('utf-8')
