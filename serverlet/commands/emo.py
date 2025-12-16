import logging
import json
from protocol import SmartFoxServerProtocol
import models

logger = logging.getLogger(__name__)

async def handle(params, room_id, session, ws=None):
    logger.info(f"Move object command received with params: {params}")
    
    station_id = session.get('current_station_id', 1)
    
    if params:
        try:
            move_data = json.loads(params[0])
            object_id = move_data.get('OID', 0)
            x = move_data.get('X', 0)
            y = move_data.get('Y', 0)
            r = move_data.get('R', 0)
            
            logger.info(f"Moving object {object_id} to ({x}, {y})")
            
            await models.update_building_position(station_id, object_id, x, y, r)
            
            response_data = json.dumps({
                "MO": {
                    "OID": object_id,
                    "X": x,
                    "Y": y,
                    "R": r
                }
            })
        except (json.JSONDecodeError, KeyError, ValueError) as e:
            logger.error(f"Error parsing move data: {e}")
            response_data = json.dumps({"MO": {}})
    else:
        response_data = json.dumps({"MO": {}})
    response = SmartFoxServerProtocol.create_extension_response(
        'emo', room_id, 0, [response_data]
    ) + '\x00'
    logger.info(f"Sending emo response")
    return response.encode('utf-8')
