import logging
import secrets
from protocol import SmartFoxServerProtocol

logger = logging.getLogger(__name__)

def generate_payment_hash():
    return secrets.token_hex(32)

async def handle(params, room_id, session, ws=None):
    logger.info(f"New cash hash command received")
    
    payment_hash = generate_payment_hash()
    
    session['payment_hash'] = payment_hash
    
    response = SmartFoxServerProtocol.create_extension_response(
        'nch', room_id, 0, [payment_hash]
    ) + '\x00'
    
    logger.info(f"Sending nch response with hash: {payment_hash[:16]}...")
    return response.encode('utf-8')
