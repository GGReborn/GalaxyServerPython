import logging
import json
from protocol import SmartFoxServerProtocol
import models

logger = logging.getLogger(__name__)

async def handle(params, room_id, session, ws=None):
    logger.info(f"Get station resources command received")
    
    station_id = session.get('current_station_id', 1)
    
    res = await models.get_station_resources(station_id)
    if not res:
        res = {
            'metal': 10000,
            'energy': 10000,
            'zetium': 10000,
            'kolloxit': 0,
            'iridium': 0,
            'shield': 0
        }
    
    resources = json.dumps({
        "M": res['metal'],
        "E": res['energy'],
        "X": res['zetium'],
        "K": res['kolloxit'],
        "I": res['iridium'],
        "SH": res['shield']
    })
    response = SmartFoxServerProtocol.create_extension_response(
        'grc', room_id, 0, [resources]
    ) + '\x00'
    logger.info(f"Sending grc response")
    return response.encode('utf-8')
