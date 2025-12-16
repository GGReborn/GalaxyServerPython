import logging
import json
import time
import asyncio
from protocol import SmartFoxServerProtocol
import models

logger = logging.getLogger(__name__)

async def handle(params, room_id, session, ws=None):
    logger.info(f"Upgrade object command received with params: {params}")
    
    station_id = session.get('current_station_id', 1)
    player_id = session.get('player_id')
    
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
                "OID": oid,
                "WID": building['wid'],
                "L": new_level,
                "X": building['x'],
                "Y": building['y'],
                "R": building.get('r', 0),
                "HP": building.get('hp', 100)
            },
            "scl": {
                "OIDL": oidl
            },
            "grc": {
                "SID": station_id,
                "T": resources['metal'],
                "S": resources['zetium'],
                "E": resources['energy'],
                "P": resources.get('population_in_use', 0)
            }
        }
        
        response_json = json.dumps(response_data)
        response = SmartFoxServerProtocol.create_extension_response(
            'eup', room_id, 0, [response_json]
        ) + '\x00'
        logger.info(f"Sending upgrade object response: OID={oid}, Level={new_level}, tutorial_step={tutorial_step}")
        
        if ws and tutorial_step > 0 and tutorial_step < 17:
            logger.info(f"EUP - Tutorial active (step {tutorial_step}), sending delayed FWO")
            asyncio.create_task(_send_fwo_delayed(ws, room_id, session, oid))
        
        return response.encode('utf-8')
        
    except Exception as e:
        logger.error(f"Error processing eup: {e}")
        response = SmartFoxServerProtocol.create_extension_response(
            'eup', room_id, 1, []
        ) + '\x00'
        return response.encode('utf-8')

async def _send_fwo_delayed(ws, room_id, session, oid):
    """Send FWO (Finish Waiting Object) after a short delay to allow client to process EUP"""
    try:
        await asyncio.sleep(0.1)
        
        station_id = session.get('current_station_id', 1)
        player_id = session.get('player_id')
        
        building = await models.get_building_by_oid(station_id, oid)
        if not building:
            logger.error(f"FWO - Building not found: OID={oid}")
            return
        
        player = await models.get_player_by_id(player_id) if player_id else None
        tutorial_step = player.get('tutorial_step', 0) if player else 0
        
        construction_queue = await models.get_construction_queue(station_id)
        oidl = await models.build_construction_slots_oidl(construction_queue, tutorial_step)
        
        fwo_data = {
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
        
        fwo_response = SmartFoxServerProtocol.create_extension_response(
            'fwo', room_id, 0, [json.dumps(fwo_data)]
        ) + '\x00'
        
        await ws.send_bytes(fwo_response.encode('utf-8'))
        logger.info(f"EUP - Delayed FWO sent successfully for OID={oid}, tutorial_step={tutorial_step}")
        
    except Exception as e:
        logger.error(f"EUP - Error sending delayed FWO: {e}")
