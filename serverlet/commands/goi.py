import logging
import json
from protocol import SmartFoxServerProtocol
import models

logger = logging.getLogger(__name__)

async def handle(params, room_id, session, ws=None):
    logger.info(f"Get owner info command received with params: {params}")
    
    target_player_id = None
    if params:
        try:
            data = json.loads(params[0])
            target_player_id = data.get('PID')
        except:
            pass
    
    if not target_player_id:
        target_player_id = session.get('user_id', 1)
    
    player = await models.get_player_by_id(target_player_id)
    if not player:
        logger.error(f"Player {target_player_id} not found")
        response = SmartFoxServerProtocol.create_extension_response(
            'goi', room_id, 4, []
        ) + '\x00'
        return response.encode('utf-8')
    
    stations = await models.get_player_stations(target_player_id)
    station_positions = []
    for station in stations:
        station_positions.append({
            "ID": station['id'],
            "X": station['x'],
            "Y": station['y'],
            "SN": station['name']
        })
    
    alliance_id = -1
    alliance_rank = 0
    alliance_name = ""
    alliance_fame = 0
    
    owner_info = {
        "OID": player['id'],
        "N": player['username'],
        "L": player.get('level', 1),
        "R": player.get('rank', 0),
        "H": player.get('honor', 0),
        "PA": player.get('activity_points', 0),
        "CF": player.get('fame_points', 0),
        "BA": player.get('num_friends', 0),
        "AID": alliance_id,
        "AR": alliance_rank,
        "AN": alliance_name,
        "ACF": alliance_fame,
        "F": player.get('faction_id', 0),
        "CH": float(player.get('current_honor', 0.0)),
        "MC": [
            player.get('medals_gold', 0),
            player.get('medals_silver', 0),
            player.get('medals_bronze', 0)
        ],
        "SP": station_positions
    }
    
    goi_json = json.dumps(owner_info)
    response = SmartFoxServerProtocol.create_extension_response(
        'goi', room_id, 0, [goi_json]
    ) + '\x00'
    logger.info(f"Sending goi response for player {target_player_id}")
    return response.encode('utf-8')
