import logging
import json
from datetime import datetime
from protocol import SmartFoxServerProtocol

logger = logging.getLogger(__name__)

async def handle(params, room_id, session, ws=None):
    logger.info(f"Checkin show command received")
    
    now = datetime.now()
    
    checkin_data = {
        "Y": now.year,
        "M": now.month,
        "D": now.day,
        "CD": [],
        "C": []
    }
    
    response_data = json.dumps(checkin_data)
    response = SmartFoxServerProtocol.create_extension_response(
        'cis', room_id, 0, [response_data]
    ) + '\x00'
    logger.info(f"Sending cis response with current date: {now.year}-{now.month}-{now.day}")
    return response.encode('utf-8')
