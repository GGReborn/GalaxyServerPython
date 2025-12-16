import logging
import json
from protocol import SmartFoxServerProtocol
import models

logger = logging.getLogger(__name__)

async def handle(params, room_id, session, ws=None):
    logger.info(f"Show researched items command received")
    
    user_id = session.get('user_id', 1)
    researches = await models.get_player_researches(user_id)
    
    research_list = []
    for research in researches:
        if research.get('completed', False):
            research_list.append({
                "WID": research['rid'],
                "L": research.get('level', 1)
            })
    
    research_data = json.dumps({
        "RL": research_list
    })
    response = SmartFoxServerProtocol.create_extension_response(
        'sri', room_id, 0, [research_data]
    ) + '\x00'
    logger.info(f"Sending sri response with {len(research_list)} researches")
    return response.encode('utf-8')
