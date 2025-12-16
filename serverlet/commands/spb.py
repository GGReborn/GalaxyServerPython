import logging
import json
from protocol import SmartFoxServerProtocol

logger = logging.getLogger(__name__)

async def handle(params, room_id, session, ws=None):
    logger.info(f"Show player booster command received")
    
    booster_data = {
        "BL": []
    }
    
    response_data = json.dumps(booster_data)
    response = SmartFoxServerProtocol.create_extension_response(
        'spb', room_id, 0, [response_data]
    ) + '\x00'
    logger.info(f"Sending spb response with empty booster list")
    return response.encode('utf-8')
