import logging
import json
import asyncio
from protocol import SmartFoxServerProtocol
import models

logger = logging.getLogger(__name__)

async def handle(params, room_id, session, ws=None):
    logger.info(f"Buy object command received with params: {params}")
    
    station_id = session.get('current_station_id', 1)
    player_id = session.get('player_id')
    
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
            "NO": {
                "WID": wid,
                "OID": oid,
                "X": x,
                "Y": y,
                "R": r,
                "L": 1,
                "HP": 100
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
        
        response = SmartFoxServerProtocol.create_extension_response(
            'ebu', room_id, 0, [json.dumps(response_data)]
        ) + '\x00'
        logger.info(f"Sending ebu response: OID={oid}, WID={wid}, tutorial_step={tutorial_step}")
        
        if ws and tutorial_step > 0 and tutorial_step < 17:
            logger.info(f"EBU - Tutorial active (step {tutorial_step}), sending delayed FWO")
            asyncio.create_task(_send_fwo_delayed(ws, room_id, session, oid))
        
        return response.encode('utf-8')
        
    except Exception as e:
        logger.error(f"Error processing ebu: {e}")
        response = SmartFoxServerProtocol.create_extension_response(
            'ebu', room_id, 0, [json.dumps({"success": True})]
        ) + '\x00'
        return response.encode('utf-8')

async def _send_fwo_delayed(ws, room_id, session, oid):
    """Send FWO (Finish Waiting Object) after a short delay to allow client to process EBU"""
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
        logger.info(f"EBU - Delayed FWO sent successfully for OID={oid}, tutorial_step={tutorial_step}")
        
    except Exception as e:
        logger.error(f"EBU - Error sending delayed FWO: {e}")
