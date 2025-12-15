import logging
import json
from protocol import SmartFoxServerProtocol
import models

logger = logging.getLogger(__name__)

async def handle(params, room_id, session, ws=None):
    logger.info(f"Disassemble object command received with params: {params}")
    
    station_id = session.get('current_station_id', 1)
    
    if not params:
        logger.error("No parameters provided for edo")
        response = SmartFoxServerProtocol.create_extension_response(
            'edo', room_id, 4, []
        ) + '\x00'
        return response.encode('utf-8')
    
    try:
        disassemble_data = json.loads(params[0])
        oid = disassemble_data.get('OID', 0)
        
        building = await models.get_building_by_oid(station_id, oid)
        if not building:
            logger.error(f"Building OID={oid} not found")
            response = SmartFoxServerProtocol.create_extension_response(
                'edo', room_id, 4, []
            ) + '\x00'
            return response.encode('utf-8')
        
        await models.delete_building(station_id, oid)
        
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
        
        refund_metal = 500
        refund_energy = 500
        new_metal = min(resources['metal_max'], resources['metal'] + refund_metal)
        new_energy = min(resources['energy_max'], resources['energy'] + refund_energy)
        await models.update_station_resources(station_id, new_metal, new_energy, resources['zetium'])
        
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
            "DO": {
                "OID": oid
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
            'edo', room_id, 0, [response_json]
        ) + '\x00'
        logger.info(f"Sending disassemble object response: OID={oid}")
        return response.encode('utf-8')
        
    except Exception as e:
        logger.error(f"Error processing edo: {e}")
        response = SmartFoxServerProtocol.create_extension_response(
            'edo', room_id, 1, []
        ) + '\x00'
        return response.encode('utf-8')
