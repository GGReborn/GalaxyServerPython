"""
Session Management
Manages client sessions and connection state.
"""

from typing import Optional, Any
import time


class Session:
    """Represents a client session"""
    
    def __init__(self, session_id: str, websocket: Optional[Any], connection_type: str):
        self.id = session_id
        self.websocket = websocket
        self.connection_type = connection_type  # "websocket" or "http"
        self.created_at = time.time()
        self.last_activity = time.time()
        
        # Session state
        self.user_id: Optional[int] = None
        self.username: Optional[str] = None
        self.room_id: int = -1
        self.zone: str = "galaxy"
        self.is_authenticated = False
        
        # HTTP polling queue
        self.message_queue = []
    
    def authenticate(self, user_id: int, username: str):
        """Mark session as authenticated"""
        self.user_id = user_id
        self.username = username
        self.is_authenticated = True
        self.last_activity = time.time()
    
    def join_room(self, room_id: int):
        """Join a room (station)"""
        self.room_id = room_id
        self.last_activity = time.time()
    
    def leave_room(self):
        """Leave current room"""
        self.room_id = -1
        self.last_activity = time.time()
    
    def queue_message(self, message: str):
        """Queue message for HTTP polling"""
        self.message_queue.append(message)
    
    def get_queued_messages(self) -> str:
        """Get and clear queued messages"""
        if not self.message_queue:
            return ""
        
        messages = "".join(self.message_queue)
        self.message_queue.clear()
        return messages
    
    def is_expired(self, timeout: int = 300) -> bool:
        """Check if session has expired"""
        return (time.time() - self.last_activity) > timeout
    
    def __repr__(self):
        return f"Session(id={self.id}, user={self.username}, room={self.room_id})"
