import logging
import json
from protocol import SmartFoxServerProtocol
import models

logger = logging.getLogger(__name__)

async def handle(params, room_id, session, ws=None):
    logger.info(f"Login extension command received with params: {params}")
    
    username = None
    password = None
    
    if params:
        try:
            login_data = json.loads(params[0])
            username = login_data.get('NOM', '')
            password = login_data.get('PW', '')
            lang = login_data.get('LANG', 'en')
            did = login_data.get('DID', '')
            conm = login_data.get('CONM', 0)
            rtm = login_data.get('RTM', 0)
            aid = login_data.get('AID', '')
            
            logger.info(f"Login attempt - Username: {username}, Lang: {lang}")
        except Exception as e:
            logger.error(f"Error parsing login params: {e}")
            username = None
    
    if not username:
        logger.warning("Login failed: no username provided")
        response = SmartFoxServerProtocol.create_extension_response(
            'lli', room_id, 2, []
        ) + '\x00'
        return response.encode('utf-8')
    
    player = await models.get_player_by_username(username)
    
    if not player:
        logger.info(f"Login failed: player '{username}' not found in database")
        response = SmartFoxServerProtocol.create_extension_response(
            'lli', room_id, 2, []
        ) + '\x00'
        logger.info(f"Sending login error response (error code 2 - PLAYER_NOT_FOUND)")
        return response.encode('utf-8')
    
    logger.info(f"Login successful for player '{username}' (ID: {player['id']})")
    
    session['logged_in'] = True
    session['user_id'] = player['id']
    session['username'] = username
    session['faction_id'] = player.get('faction_id', 0)
    session['player'] = player
    
    response = SmartFoxServerProtocol.create_extension_response(
        'lli', room_id, 0, []
    ) + '\x00'
    logger.info(f"Sending login success response (error code 0)")
    return response.encode('utf-8')
