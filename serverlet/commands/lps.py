import logging
from protocol import SmartFoxServerProtocol
import models

logger = logging.getLogger(__name__)

async def handle(params, room_id, session, ws=None):
    logger.info(f"Set station name command received with params: {params}")
    if params:
        station_name = params[0]
        session['station_name'] = station_name
        
        user_id = session.get('user_id')
        if user_id:
            stations = await models.get_player_stations(user_id)
            if stations:
                await models.update_station_name(stations[0]['id'], station_name)
        
        logger.info(f"Station name set to: {station_name}")
    response = SmartFoxServerProtocol.create_extension_response(
        'lps', room_id, 0, []
    ) + '\x00'
    logger.info(f"Sending lps response")
    return response.encode('utf-8')
