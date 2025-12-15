import logging
import json
from protocol import SmartFoxServerProtocol
import models

logger = logging.getLogger(__name__)

async def handle(params, room_id, session, ws=None):
    logger.info(f"Buy object command received with params: {params}")
    
    station_id = session.get('current_station_id', 1)
    
    if not params:
        response = SmartFoxServerProtocol.create_extension_response(
            'ebu', room_id, 0, [json.dumps({"success": True})]
        ) + '\x00'
        logger.info(f"Sending ebu response (no params)")
        return response.encode('utf-8')
    
    try:
        buy_data = json.loads(params[0])
        wid = buy_data.get('WID', 0)
        x = buy_data.get('X', 0)
        y = buy_data.get('Y', 0)
        r = buy_data.get('R', 0)
        
        oid = await models.get_next_building_oid(station_id)
        
        await models.create_building(station_id, wid, oid, x, y, r, 1)
        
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
            "O": {
                "WID": wid,
                "OID": oid,
                "X": x,
                "Y": y,
                "R": r,
                "L": 1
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
        
        response = SmartFoxServerProtocol.create_extension_response(
            'ebu', room_id, 0, [json.dumps(response_data)]
        ) + '\x00'
        logger.info(f"Sending ebu response: OID={oid}, WID={wid}")
        return response.encode('utf-8')
        
    except Exception as e:
        logger.error(f"Error processing ebu: {e}")
        response = SmartFoxServerProtocol.create_extension_response(
            'ebu', room_id, 0, [json.dumps({"success": True})]
        ) + '\x00'
        return response.encode('utf-8')
