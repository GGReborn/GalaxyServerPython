"""
SmartFoxServer 1.6.x Protocol Handler
Implements the SmartFoxServer protocol used by the AS3 client.
"""

import asyncio
import websockets
from aiohttp import web
import json
import xml.etree.ElementTree as ET
from typing import Dict, Optional, Any
import secrets

from .session import Session
from .message_parser import MessageParser
from ..handlers.command_router import CommandRouter


class SmartFoxServer:
    """SmartFoxServer protocol implementation"""
    
    # Message type constants (from AS3 client)
    MSG_XML = "<"
    MSG_JSON = "{"
    MSG_STR = "%"
    EOM = b'\x00'  # End of message marker
    
    def __init__(self, database, logger):
        self.db = database
        self.logger = logger
        self.sessions: Dict[str, Session] = {}
        self.parser = MessageParser(logger)
        self.router = CommandRouter(database, logger)
        
        self.ws_server = None
        self.http_app = None
        self.http_runner = None
    
    async def start(self, ws_host="0.0.0.0", ws_port=9339, http_host="0.0.0.0", http_port=8080):
        """Start WebSocket and HTTP servers"""
        
        # Start WebSocket server
        self.ws_server = await websockets.serve(
            self.handle_websocket,
            ws_host,
            ws_port
        )
        
        # Start HTTP server (BlueBox fallback)
        self.http_app = web.Application()
        self.http_app.router.add_post('/BlueBox/poll.php', self.handle_http_poll)
        self.http_app.router.add_post('/BlueBox/send.php', self.handle_http_send)
        
        self.http_runner = web.AppRunner(self.http_app)
        await self.http_runner.setup()
        site = web.TCPSite(self.http_runner, http_host, http_port)
        await site.start()
    
    async def stop(self):
        """Stop all servers"""
        if self.ws_server:
            self.ws_server.close()
            await self.ws_server.wait_closed()
        
        if self.http_runner:
            await self.http_runner.cleanup()
    
    async def handle_websocket(self, websocket, path):
        """Handle WebSocket connection"""
        session_id = secrets.token_hex(16)
        session = Session(session_id, websocket, "websocket")
        self.sessions[session_id] = session
        
        self.logger.info(f"WebSocket connection established: {session_id}")
        
        try:
            async for message in websocket:
                await self.handle_message(session, message)
        except websockets.exceptions.ConnectionClosed:
            self.logger.info(f"WebSocket connection closed: {session_id}")
        except Exception as e:
            self.logger.error(f"WebSocket error: {e}", exc_info=True)
        finally:
            if session_id in self.sessions:
                del self.sessions[session_id]
    
    async def handle_http_poll(self, request):
        """Handle HTTP polling request (BlueBox)"""
        session_id = request.query.get('sessid', '')
        
        if session_id not in self.sessions:
            # Create new session
            session = Session(session_id or secrets.token_hex(16), None, "http")
            self.sessions[session.id] = session
        
        session = self.sessions[session_id]
        
        # Return any queued messages
        messages = session.get_queued_messages()
        if messages:
            return web.Response(text=messages, content_type='text/plain')
        else:
            return web.Response(text='', content_type='text/plain')
    
    async def handle_http_send(self, request):
        """Handle HTTP send request (BlueBox)"""
        session_id = request.query.get('sessid', '')
        data = await request.text()
        
        if session_id in self.sessions:
            session = self.sessions[session_id]
            await self.handle_message(session, data)
        
        return web.Response(text='OK', content_type='text/plain')
    
    async def handle_message(self, session: Session, message: Any):
        """Handle incoming message"""
        try:
            # Handle binary WebSocket messages
            if isinstance(message, bytes):
                message = message.rstrip(self.EOM).decode('utf-8')
            
            # Parse message
            parsed = self.parser.parse(message)
            if not parsed:
                self.logger.warning(f"Failed to parse message: {message[:100]}")
                return
            
            msg_type = parsed['type']
            msg_data = parsed['data']
            
            self.logger.debug(f"Received {msg_type} message: {msg_data}")
            
            # Route message to appropriate handler
            response = await self.router.route(session, msg_type, msg_data)
            
            # Send response if any
            if response:
                await self.send_message(session, response)
                
        except Exception as e:
            self.logger.error(f"Error handling message: {e}", exc_info=True)
    
    async def send_message(self, session: Session, message: Dict[str, Any]):
        """Send message to client"""
        try:
            # Format message based on type
            formatted = self.parser.format(message)
            
            if session.connection_type == "websocket" and session.websocket:
                # Send via WebSocket
                if isinstance(formatted, str):
                    formatted = formatted.encode('utf-8') + self.EOM
                await session.websocket.send(formatted)
            elif session.connection_type == "http":
                # Queue for HTTP polling
                session.queue_message(formatted)
            
            self.logger.debug(f"Sent message to {session.id}: {message.get('cmd', 'unknown')}")
            
        except Exception as e:
            self.logger.error(f"Error sending message: {e}", exc_info=True)
