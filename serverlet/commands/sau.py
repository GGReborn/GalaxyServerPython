import logging
import json
from protocol import SmartFoxServerProtocol
import models

logger = logging.getLogger(__name__)

async def handle(params, room_id, session, ws=None):
    logger.info(f"Show all units command received")
    
    user_id = session.get('user_id', 1)
    station_id = session.get('current_station_id', 1)
    
    units = await models.get_player_units(user_id, station_id)
    
    unit_list = []
    for unit in units:
        unit_list.append({
            "WID": unit['uwid'],
            "A": unit.get('count', 0),
            "L": unit.get('level', 1)
        })
    
    units_data = json.dumps({
        "UWIDL": unit_list
    })
    response = SmartFoxServerProtocol.create_extension_response(
        'sau', room_id, 0, [units_data]
    ) + '\x00'
    logger.info(f"Sending sau response with {len(unit_list)} units")
    return response.encode('utf-8')
