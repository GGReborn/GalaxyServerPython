import logging
import json
import time
from protocol import SmartFoxServerProtocol
import models

logger = logging.getLogger(__name__)

async def handle(params, room_id, session, ws=None):
    logger.info(f"Upgrade object command received with params: {params}")
    
    station_id = session.get('current_station_id', 1)
    
    if not params:
        logger.error("No parameters provided for eup")
        response = SmartFoxServerProtocol.create_extension_response(
            'eup', room_id, 4, []
        ) + '\x00'
        return response.encode('utf-8')
    
    try:
        upgrade_data = json.loads(params[0])
        oid = upgrade_data.get('OID', 0)
        
        building = await models.get_building_by_oid(station_id, oid)
        if not building:
            logger.error(f"Building OID={oid} not found")
            response = SmartFoxServerProtocol.create_extension_response(
                'eup', room_id, 4, []
            ) + '\x00'
            return response.encode('utf-8')
        
        new_level = building['level'] + 1
        upgrade_time = 60 * new_level
        current_time = int(time.time())
        upgrade_end_time = current_time + upgrade_time
        
        await models.update_building_level(station_id, oid, new_level, upgrade_end_time)
        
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
        
        response_data = {
            "UO": {
                "OID": oid,
                "WID": building['wid'],
                "L": new_level,
                "UT": upgrade_time,
                "CT": upgrade_end_time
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
        
        response_json = json.dumps(response_data)
        response = SmartFoxServerProtocol.create_extension_response(
            'eup', room_id, 0, [response_json]
        ) + '\x00'
        logger.info(f"Sending upgrade object response: OID={oid}, Level={new_level}")
        return response.encode('utf-8')
        
    except Exception as e:
        logger.error(f"Error processing eup: {e}")
        response = SmartFoxServerProtocol.create_extension_response(
            'eup', room_id, 1, []
        ) + '\x00'
        return response.encode('utf-8')
