"""
Message Parser
Parses and formats SmartFoxServer protocol messages.
"""

import json
import xml.etree.ElementTree as ET
from typing import Dict, Any, Optional


class MessageParser:
    """Parses and formats SmartFoxServer messages"""
    
    def __init__(self, logger):
        self.logger = logger
    
    def parse(self, message: str) -> Optional[Dict[str, Any]]:
        """
        Parse incoming message and return structured data.
        
        Supports:
        - XML messages: <msg t='sys'><body action='cmd' r='roomId'>...</body></msg>
        - JSON messages: {"t":"xt","b":{...}}
        - XT String messages: %xt%zone%cmd%roomId%param1%param2%...%
        """
        if not message:
            return None
        
        message = message.strip()
        
        # XML message
        if message.startswith('<'):
            return self._parse_xml(message)
        
        # JSON message
        elif message.startswith('{'):
            return self._parse_json(message)
        
        # XT String message
        elif message.startswith('%'):
            return self._parse_xt_string(message)
        
        else:
            self.logger.warning(f"Unknown message format: {message[:50]}")
            return None
    
    def _parse_xml(self, message: str) -> Optional[Dict[str, Any]]:
        """Parse XML message"""
        try:
            root = ET.fromstring(message)
            msg_type = root.get('t', 'sys')
            body = root.find('body')
            
            if body is None:
                return None
            
            action = body.get('action', '')
            room_id = int(body.get('r', -1))
            
            # Extract body data
            body_data = body.text or ''
            
            return {
                'type': msg_type,
                'data': {
                    'action': action,
                    'room_id': room_id,
                    'body': body_data
                }
            }
        except Exception as e:
            self.logger.error(f"Error parsing XML message: {e}")
            return None
    
    def _parse_json(self, message: str) -> Optional[Dict[str, Any]]:
        """Parse JSON message"""
        try:
            data = json.loads(message)
            msg_type = data.get('t', 'xt')
            
            if msg_type == 'xt':
                # Extension message
                body = data.get('b', {})
                return {
                    'type': 'xt',
                    'data': {
                        'zone': body.get('x', 'galaxy'),
                        'cmd': body.get('c', ''),
                        'room_id': body.get('r', -1),
                        'params': body.get('p', {})
                    }
                }
            else:
                # System message
                return {
                    'type': msg_type,
                    'data': data.get('b', {})
                }
        except json.JSONDecodeError as e:
            self.logger.error(f"Error parsing JSON message: {e}")
            return None
    
    def _parse_xt_string(self, message: str) -> Optional[Dict[str, Any]]:
        """Parse XT string message: %xt%zone%cmd%roomId%param1%param2%...%"""
        try:
            parts = message.strip('%').split('%')
            
            if len(parts) < 4:
                return None
            
            if parts[0] != 'xt':
                return None
            
            zone = parts[1]
            cmd = parts[2]
            room_id = int(parts[3]) if parts[3] else -1
            params = parts[4:] if len(parts) > 4 else []
            
            return {
                'type': 'xt',
                'data': {
                    'zone': zone,
                    'cmd': cmd,
                    'room_id': room_id,
                    'params': params
                }
            }
        except Exception as e:
            self.logger.error(f"Error parsing XT string message: {e}")
            return None
    
    def format(self, message: Dict[str, Any]) -> str:
        """
        Format outgoing message.
        
        Message format:
        {
            'type': 'xt' or 'sys',
            'cmd': 'command_code',
            'room_id': int,
            'data': {...}
        }
        """
        msg_type = message.get('type', 'xt')
        
        if msg_type == 'xt':
            # Use JSON format for XT messages
            return self._format_json_xt(message)
        else:
            # Use XML format for system messages
            return self._format_xml(message)
    
    def _format_json_xt(self, message: Dict[str, Any]) -> str:
        """Format XT message as JSON"""
        cmd = message.get('cmd', '')
        room_id = message.get('room_id', -1)
        data = message.get('data', {})
        zone = message.get('zone', 'galaxy')
        
        msg = {
            "t": "xt",
            "b": {
                "x": zone,
                "c": cmd,
                "r": room_id,
                "p": data
            }
        }
        
        return json.dumps(msg, separators=(',', ':'))
    
    def _format_xml(self, message: Dict[str, Any]) -> str:
        """Format system message as XML"""
        action = message.get('cmd', '')
        room_id = message.get('room_id', -1)
        data = message.get('data', '')
        
        # Convert dict data to XML string if needed
        if isinstance(data, dict):
            data = json.dumps(data)
        
        xml = f"<msg t='sys'><body action='{action}' r='{room_id}'>{data}</body></msg>"
        return xml
