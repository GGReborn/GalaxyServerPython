import logging
import json
from protocol import SmartFoxServerProtocol
import models

logger = logging.getLogger(__name__)

async def handle(params, room_id, session, ws=None):
    logger.info(f"Get production data command received")
    
    station_id = session.get('current_station_id', 1)
    
    resources = await models.get_station_resources(station_id)
    if not resources:
        resources = {
            'base_storage': 10000,
            'metal_production_per_hour': 0,
            'zetium_production_per_hour': 0,
            'energy_production_per_hour': 0
        }
    
    production_data = {
        "BS": resources.get('base_storage', 10000),
        "TP": resources.get('metal_production_per_hour', 0),
        "SP": resources.get('zetium_production_per_hour', 0),
        "EP": resources.get('energy_production_per_hour', 0)
    }
    
    response_data = json.dumps(production_data)
    response = SmartFoxServerProtocol.create_extension_response(
        'gpa', room_id, 0, [response_data]
    ) + '\x00'
    logger.info(f"Sending gpa response with production data")
    return response.encode('utf-8')
