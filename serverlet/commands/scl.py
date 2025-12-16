import logging
import json
from protocol import SmartFoxServerProtocol
import models

logger = logging.getLogger(__name__)

async def handle(params, room_id, session, ws=None):
    logger.info(f"Show construction list command received")
    
    station_id = session.get('current_station_id', 1)
    player_id = session.get('player_id')
    
    player = await models.get_player_by_id(player_id) if player_id else None
    tutorial_step = player.get('tutorial_step', 0) if player else 0
    
    construction_queue = await models.get_construction_queue(station_id)
    oidl = await models.build_construction_slots_oidl(construction_queue, tutorial_step)
    
    construction_list = json.dumps({
        "OIDL": oidl
    })
    response = SmartFoxServerProtocol.create_extension_response(
        'scl', room_id, 0, [construction_list]
    ) + '\x00'
    logger.info(f"Sending scl response with {len(oidl)} slots (tutorial_step={tutorial_step})")
    return response.encode('utf-8')
