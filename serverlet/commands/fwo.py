import logging
import json
from protocol import SmartFoxServerProtocol
import models

logger = logging.getLogger(__name__)

async def handle(params, room_id, session, ws=None):
    logger.info(f"Finish waiting object command received with params: {params}")
    
    station_id = session.get('current_station_id', 1)
    player_id = session.get('player_id')
    
    if not params:
        response = SmartFoxServerProtocol.create_extension_response(
            'fwo', room_id, 0, [json.dumps({"success": True})]
        ) + '\x00'
        logger.info(f"Sending fwo response (no params)")
        return response.encode('utf-8')
    
    try:
        finish_data = json.loads(params[0])
        oid = finish_data.get('OID', 0)
        
        building = await models.get_building_by_oid(station_id, oid)
        if not building:
            logger.error(f"Building not found: OID={oid}, station={station_id}")
            response = SmartFoxServerProtocol.create_extension_response(
                'fwo', room_id, 1, [json.dumps({"error": "Building not found"})]
            ) + '\x00'
            return response.encode('utf-8')
        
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
        
        player = await models.get_player_by_id(player_id) if player_id else None
        tutorial_step = player.get('tutorial_step', 0) if player else 0
        
        construction_queue = await models.get_construction_queue(station_id)
        oidl = await models.build_construction_slots_oidl(construction_queue, tutorial_step)
        
        response_data = {
            "O": {
                "WID": building['wid'],
                "OID": building['oid'],
                "X": building['x'],
                "Y": building['y'],
                "R": building['r'],
                "L": building['level'],
                "HP": building['hp']
            },
            "scl": {
                "OIDL": oidl
            },
            "gxp": {
                "XP": 0,
                "L": player.get('level', 1) if player else 1
            }
        }
        
        response = SmartFoxServerProtocol.create_extension_response(
            'fwo', room_id, 0, [json.dumps(response_data)]
        ) + '\x00'
        logger.info(f"Sending fwo response: OID={oid}, WID={building['wid']}, tutorial_step={tutorial_step}")
        return response.encode('utf-8')
        
    except Exception as e:
        logger.error(f"Error processing fwo: {e}")
        response = SmartFoxServerProtocol.create_extension_response(
            'fwo', room_id, 1, [json.dumps({"error": str(e)})]
        ) + '\x00'
        return response.encode('utf-8')
