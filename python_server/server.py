#!/usr/bin/env python3
"""
GalaxyRevive Python Server
Main entry point for the SmartFoxServer-compatible game server.
"""

import asyncio
import logging
import signal
import sys
from pathlib import Path

# Add parent directory to path
sys.path.insert(0, str(Path(__file__).parent))

from protocol.smartfox import SmartFoxServer
from database.db import Database
from utils.logger import setup_logger

# Server configuration
WEBSOCKET_HOST = "0.0.0.0"
WEBSOCKET_PORT = 9339
HTTP_HOST = "0.0.0.0"
HTTP_PORT = 8080

# Database configuration  
DB_CONFIG = {
    "host": "localhost",
    "port": 3306,
    "user": "root",
    "password": "",
    "database": "galaxyrevive"
}


class GalaxyReviveServer:
    """Main server class"""
    
    def __init__(self):
        self.logger = setup_logger("GalaxyServer")
        self.db = Database(DB_CONFIG)
        self.smartfox = SmartFoxServer(self.db, self.logger)
        self.running = False
    
    async def start(self):
        """Start all server components"""
        self.logger.info("=" * 80)
        self.logger.info("GalaxyRevive Python Server Starting...")
        self.logger.info("=" * 80)
        
        try:
            # Initialize database
            self.logger.info("Initializing database connection...")
            await self.db.connect()
            self.logger.info("✓ Database connected")
            
            # Start SmartFox server
            self.logger.info(f"Starting WebSocket server on {WEBSOCKET_HOST}:{WEBSOCKET_PORT}...")
            self.logger.info(f"Starting HTTP server on {HTTP_HOST}:{HTTP_PORT}...")
            
            self.running = True
            await self.smartfox.start(
                ws_host=WEBSOCKET_HOST,
                ws_port=WEBSOCKET_PORT,
                http_host=HTTP_HOST,
                http_port=HTTP_PORT
            )
            
            self.logger.info("=" * 80)
            self.logger.info("✓ Server started successfully!")
            self.logger.info("=" * 80)
            self.logger.info(f"WebSocket: ws://{WEBSOCKET_HOST}:{WEBSOCKET_PORT}")
            self.logger.info(f"HTTP:      http://{HTTP_HOST}:{HTTP_PORT}")
            self.logger.info("=" * 80)
            self.logger.info("Press Ctrl+C to stop the server")
            self.logger.info("=" * 80)
            
            # Keep running until stopped
            while self.running:
                await asyncio.sleep(1)
                
        except Exception as e:
            self.logger.error(f"Failed to start server: {e}", exc_info=True)
            raise
    
    async def stop(self):
        """Stop all server components"""
        self.logger.info("=" * 80)
        self.logger.info("Shutting down server...")
        self.logger.info("=" * 80)
        
        self.running = False
        
        # Stop SmartFox server
        await self.smartfox.stop()
        
        # Close database connection
        await self.db.disconnect()
        
        self.logger.info("✓ Server stopped")


async def main():
    """Main entry point"""
    server = GalaxyReviveServer()
    
    # Setup signal handlers
    def signal_handler(sig, frame):
        asyncio.create_task(server.stop())
    
    signal.signal(signal.SIGINT, signal_handler)
    signal.signal(signal.SIGTERM, signal_handler)
    
    try:
        await server.start()
    except KeyboardInterrupt:
        await server.stop()
    except Exception as e:
        logging.error(f"Server error: {e}", exc_info=True)
        await server.stop()
        sys.exit(1)


if __name__ == "__main__":
    asyncio.run(main())
