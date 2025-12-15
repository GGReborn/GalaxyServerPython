"""
Account Handler
Handles authentication and account-related commands.
"""

from typing import Dict, Any
import hashlib
from ..protocol.session import Session


class AccountHandler:
    """Handles account commands"""
    
    # Error codes from AS3 client (ErrorCodes.as)
    ALL_OK = 0
    PLAYER_NOT_FOUND = 101
    INVALID_PASSWORD = 102
    IS_BANNED = 103
    USERNAME_ALREADY_EXISTS = 104
    INVALID_EMAIL = 105
    NOT_ENOUGH_CURRENCY_PREMIUM = 201
    
    def __init__(self, database, logger):
        self.db = database
        self.logger = logger
    
    def _hash_password(self, password: str) -> str:
        """Hash password using SHA256"""
        return hashlib.sha256(password.encode('utf-8')).hexdigest()
    
    async def login(self, session: Session, room_id: int, params: Dict[str, Any]) -> Dict[str, Any]:
        """
        Handle login command (lli)
        
        C2S Parameters:
        - NOM: String (username)
        - PW: String (password)
        - LANG: String (language)
        - DID: String (device ID)
        - CONM: Number (connection mode)
        - RTM: Number (runtime)
        - AID: String (application ID)
        """
        username = params.get('NOM', '')
        password = params.get('PW', '')
        lang = params.get('LANG', 'en')
        device_id = params.get('DID', '')
        
        self.logger.info(f"Login attempt: {username}")
        
        # Query user from database
        user = await self.db.fetchone(
            "SELECT id, username, password_hash, is_banned FROM users WHERE username = %s",
            (username,)
        )
        
        if not user:
            self.logger.warning(f"Login failed: user not found - {username}")
            return {
                'type': 'xt',
                'cmd': 'lli',
                'room_id': room_id,
                'data': {
                    'EC': self.PLAYER_NOT_FOUND
                }
            }
        
        # Check if banned
        if user['is_banned']:
            self.logger.warning(f"Login failed: user banned - {username}")
            return {
                'type': 'xt',
                'cmd': 'lli',
                'room_id': room_id,
                'data': {
                    'EC': self.IS_BANNED
                }
            }
        
        # Verify password
        password_hash = self._hash_password(password)
        if user['password_hash'] != password_hash:
            self.logger.warning(f"Login failed: invalid password - {username}")
            return {
                'type': 'xt',
                'cmd': 'lli',
                'room_id': room_id,
                'data': {
                    'EC': self.INVALID_PASSWORD
                }
            }
        
        # Update last login
        await self.db.execute(
            "UPDATE users SET last_login = NOW(), language = %s, device_id = %s WHERE id = %s",
            (lang, device_id, user['id'])
        )
        
        # Authenticate session
        session.authenticate(user['id'], user['username'])
        
        self.logger.info(f"Login successful: {username} (user_id={user['id']})")
        
        # Send success response
        return {
            'type': 'xt',
            'cmd': 'lli',
            'room_id': room_id,
            'data': {
                'EC': self.ALL_OK
            }
        }
    
    async def register(self, session: Session, room_id: int, params: Dict[str, Any]) -> Dict[str, Any]:
        """
        Handle register command (lre)
        
        C2S Parameters:
        - NAME: String (username)
        - MAIL: String (email)
        - PW: String (password)
        - REF: String (referrer)
        - LANG: String (language)
        - DID: int (device ID)
        - CONM: Number (connection mode)
        - RTM: Number (runtime)
        - AID: String (application ID)
        - campaignVars: String
        - campainPId: Number
        - campainCr: Number
        - campainLP: Number
        - adID: int
        - timeZone: int
        """
        username = params.get('NAME', '')
        email = params.get('MAIL', '')
        password = params.get('PW', '')
        lang = params.get('LANG', 'en')
        device_id = params.get('DID', '')
        
        self.logger.info(f"Registration attempt: {username} ({email})")
        
        # Validate username
        if not username or len(username) < 3:
            return {
                'type': 'xt',
                'cmd': 'lre',
                'room_id': room_id,
                'data': {
                    'EC': 1,  # Generic error
                    'ERR': 'Username too short'
                }
            }
        
        # Validate email
        if not email or '@' not in email:
            return {
                'type': 'xt',
                'cmd': 'lre',
                'room_id': room_id,
                'data': {
                    'EC': self.INVALID_EMAIL
                }
            }
        
        # Check if username exists
        existing_user = await self.db.fetchone(
            "SELECT id FROM users WHERE username = %s",
            (username,)
        )
        
        if existing_user:
            self.logger.warning(f"Registration failed: username exists - {username}")
            return {
                'type': 'xt',
                'cmd': 'lre',
                'room_id': room_id,
                'data': {
                    'EC': self.USERNAME_ALREADY_EXISTS
                }
            }
        
        # Check if email exists
        existing_email = await self.db.fetchone(
            "SELECT id FROM users WHERE email = %s",
            (email,)
        )
        
        if existing_email:
            self.logger.warning(f"Registration failed: email exists - {email}")
            return {
                'type': 'xt',
                'cmd': 'lre',
                'room_id': room_id,
                'data': {
                    'EC': self.INVALID_EMAIL
                }
            }
        
        # Hash password
        password_hash = self._hash_password(password)
        
        # Create user
        user_id = await self.db.insert(
            """INSERT INTO users (username, password_hash, email, language, device_id, faction) 
               VALUES (%s, %s, %s, %s, %s, 0)""",
            (username, password_hash, email, lang, device_id)
        )
        
        # Create default station for user
        station_id = await self.db.insert(
            "INSERT INTO stations (user_id, name, x, y, sector_id, level) VALUES (%s, %s, 0, 0, 1, 1)",
            (user_id, f"{username}'s Station")
        )
        
        # Initialize resources for station
        await self.db.insert(
            """INSERT INTO resources (station_id, metal, energy, zetium, metal_max, energy_max, zetium_max, credits, honor)
               VALUES (%s, 1000, 1000, 0, 10000, 10000, 10000, 0, 0)""",
            (station_id,)
        )
        
        # Initialize tutorial progress
        await self.db.insert(
            "INSERT INTO tutorial_progress (user_id, current_step, completed) VALUES (%s, 0, FALSE)",
            (user_id,)
        )
        
        # Authenticate session
        session.authenticate(user_id, username)
        
        self.logger.info(f"Registration successful: {username} (user_id={user_id})")
        
        return {
            'type': 'xt',
            'cmd': 'lre',
            'room_id': room_id,
            'data': {
                'EC': self.ALL_OK,
                'UID': user_id
            }
        }
    
    async def create_avatar(self, session: Session, room_id: int, params: Dict[str, Any]) -> Dict[str, Any]:
        """Handle create avatar command (lca)"""
        self.logger.info("Create avatar request")
        
        # TODO: Implement avatar creation
        return {
            'type': 'xt',
            'cmd': 'lca',
            'room_id': room_id,
            'data': {
                'EC': self.ALL_OK
            }
        }
    
    async def set_player_name(self, session: Session, room_id: int, params: Dict[str, Any]) -> Dict[str, Any]:
        """Handle set player name command (lpn)"""
        self.logger.info("Set player name request")
        
        return {
            'type': 'xt',
            'cmd': 'lpn',
            'room_id': room_id,
            'data': {
                'EC': self.ALL_OK
            }
        }
    
    async def set_station_name(self, session: Session, room_id: int, params: Dict[str, Any]) -> Dict[str, Any]:
        """Handle set station name command (lps)"""
        self.logger.info("Set station name request")
        
        return {
            'type': 'xt',
            'cmd': 'lps',
            'room_id': room_id,
            'data': {
                'EC': self.ALL_OK
            }
        }
    
    async def set_faction(self, session: Session, room_id: int, params: Dict[str, Any]) -> Dict[str, Any]:
        """Handle set faction command (lpf)"""
        self.logger.info("Set faction request")
        
        return {
            'type': 'xt',
            'cmd': 'lpf',
            'room_id': room_id,
            'data': {
                'EC': self.ALL_OK
            }
        }
    
    async def change_password(self, session: Session, room_id: int, params: Dict[str, Any]) -> Dict[str, Any]:
        """Handle change password command (lcp)"""
        self.logger.info("Change password request")
        
        return {
            'type': 'xt',
            'cmd': 'lcp',
            'room_id': room_id,
            'data': {
                'EC': self.ALL_OK
            }
        }
    
    async def force_startup_data(self, session: Session, room_id: int, params: Dict[str, Any]) -> Dict[str, Any]:
        """Handle force startup data command (lsd)"""
        self.logger.info("Force startup data request")
        
        # TODO: Send all startup data
        return {
            'type': 'xt',
            'cmd': 'lsd',
            'room_id': room_id,
            'data': {
                'EC': self.ALL_OK
            }
        }
    
    async def get_player_identity(self, session: Session, room_id: int, params: Dict[str, Any]) -> Dict[str, Any]:
        """Handle get player identity command (gpi)"""
        self.logger.info("Get player identity request")
        
        return {
            'type': 'xt',
            'cmd': 'gpi',
            'room_id': room_id,
            'data': {
                'EC': self.ALL_OK,
                'PID': session.user_id,
                'NOM': session.username
            }
        }
    
    async def cheat(self, session: Session, room_id: int, params: Dict[str, Any]) -> Dict[str, Any]:
        """Handle cheat command (che)"""
        self.logger.warning(f"Cheat command used: {params}")
        
        # TODO: Implement cheat commands for development
        return None
    
    async def bug_report(self, session: Session, room_id: int, params: Dict[str, Any]) -> Dict[str, Any]:
        """Handle bug report command (brp)"""
        self.logger.info(f"Bug report: {params}")
        
        return {
            'type': 'xt',
            'cmd': 'brp',
            'room_id': room_id,
            'data': {
                'EC': self.ALL_OK
            }
        }
    
    async def change_faction(self, session: Session, room_id: int, params: Dict[str, Any]) -> Dict[str, Any]:
        """Handle change faction command (cfn)"""
        return await self.set_faction(session, room_id, params)
    
    async def change_base_name(self, session: Session, room_id: int, params: Dict[str, Any]) -> Dict[str, Any]:
        """Handle change base name command (cbn)"""
        return await self.set_station_name(session, room_id, params)
    
    async def change_language(self, session: Session, room_id: int, params: Dict[str, Any]) -> Dict[str, Any]:
        """Handle change language command (clg)"""
        self.logger.info(f"Change language: {params}")
        
        return {
            'type': 'xt',
            'cmd': 'clg',
            'room_id': room_id,
            'data': {
                'EC': self.ALL_OK
            }
        }
