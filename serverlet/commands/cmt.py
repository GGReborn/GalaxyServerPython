import logging
import json
from protocol import SmartFoxServerProtocol
import models

logger = logging.getLogger(__name__)

async def handle(params, room_id, session, ws=None):
    logger.info(f"Coma teaser command received")
    
    teasers = await models.get_active_teasers()
    
    teaser_list = [{"type": t['type'], "tid": t['tid']} for t in teasers]
    
    teaser_json = json.dumps(teaser_list)
    
    response = SmartFoxServerProtocol.create_extension_response(
        'cmt', room_id, 0, [teaser_json]
    ) + '\x00'
    
    logger.info(f"Sending cmt response with {len(teaser_list)} teasers")
    return response.encode('utf-8')
