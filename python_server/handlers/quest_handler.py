"""
Quest Handler
Handles quest system and tutorial commands.
"""

from typing import Dict, Any
from ..protocol.session import Session


class QuestHandler:
    """Handles quest and tutorial commands"""
    
    # Error codes
    ALL_OK = 0
    
    def __init__(self, database, logger):
        self.db = database
        self.logger = logger
    
    async def tutorial_step_done(self, session: Session, room_id: int, params: Dict[str, Any]) -> Dict[str, Any]:
        """
        Handle tutorial step done command (tsd)
        
        C2S Parameters:
        - S: int (step number)
        """
        step = params.get('S', 0)
        
        if not session.is_authenticated or not session.user_id:
            self.logger.warning("Tutorial step done called without authentication")
            return {
                'type': 'xt',
                'cmd': 'tsd',
                'room_id': room_id,
                'data': {
                    'EC': 1  # Not authenticated
                }
            }
        
        self.logger.info(f"Tutorial step done: user_id={session.user_id}, step={step}")
        
        # Update tutorial progress
        await self.db.execute(
            """UPDATE tutorial_progress 
               SET current_step = %s, updated_at = NOW() 
               WHERE user_id = %s""",
            (step, session.user_id)
        )
        
        # Check if tutorial is complete (typically step 20+ marks completion)
        if step >= 20:
            await self.db.execute(
                """UPDATE tutorial_progress 
                   SET completed = TRUE 
                   WHERE user_id = %s""",
                (session.user_id,)
            )
            self.logger.info(f"Tutorial completed for user_id={session.user_id}")
        
        # Send response - server may send rewards or next tutorial step
        return {
            'type': 'xt',
            'cmd': 'tcs',  # Tutorial Current Step (server response)
            'room_id': room_id,
            'data': {
                'EC': self.ALL_OK,
                'S': step  # Current step
            }
        }
    
    async def show_quests(self, session: Session, room_id: int, params: Dict[str, Any]) -> Dict[str, Any]:
        """Handle show quests command (qus)"""
        self.logger.info(f"Show quests: user_id={session.user_id}")
        
        if not session.is_authenticated:
            return {
                'type': 'xt',
                'cmd': 'qus',
                'room_id': room_id,
                'data': {
                    'EC': 1
                }
            }
        
        # Fetch user quests from database
        quests = await self.db.fetchall(
            "SELECT quest_id, status, progress FROM quests WHERE user_id = %s",
            (session.user_id,)
        )
        
        return {
            'type': 'xt',
            'cmd': 'qus',
            'room_id': room_id,
            'data': {
                'EC': self.ALL_OK,
                'QS': quests or []  # Quest list
            }
        }
    
    async def show_startup_quests(self, session: Session, room_id: int, params: Dict[str, Any]) -> Dict[str, Any]:
        """Handle show startup quests command (qss)"""
        # Similar to show_quests but for initial quests
        return await self.show_quests(session, room_id, params)
    
    async def quest_accomplished(self, session: Session, room_id: int, params: Dict[str, Any]) -> Dict[str, Any]:
        """Handle quest accomplished command (qac)"""
        quest_id = params.get('QID', 0)
        
        self.logger.info(f"Quest accomplished: user_id={session.user_id}, quest_id={quest_id}")
        
        # Update quest status
        await self.db.execute(
            """UPDATE quests 
               SET status = 'completed', completed_at = NOW() 
               WHERE user_id = %s AND quest_id = %s""",
            (session.user_id, quest_id)
        )
        
        return {
            'type': 'xt',
            'cmd': 'qac',
            'room_id': room_id,
            'data': {
                'EC': self.ALL_OK
            }
        }
    
    async def quest_reward_confirmed(self, session: Session, room_id: int, params: Dict[str, Any]) -> Dict[str, Any]:
        """Handle quest reward confirmed command (qrc)"""
        return {
            'type': 'xt',
            'cmd': 'qrc',
            'room_id': room_id,
            'data': {
                'EC': self.ALL_OK
            }
        }
    
    async def quest_activate(self, session: Session, room_id: int, params: Dict[str, Any]) -> Dict[str, Any]:
        """Handle quest activate command (qa)"""
        quest_id = params.get('QID', 0)
        
        # Activate quest for user
        existing = await self.db.fetchone(
            "SELECT id FROM quests WHERE user_id = %s AND quest_id = %s",
            (session.user_id, quest_id)
        )
        
        if not existing:
            await self.db.insert(
                "INSERT INTO quests (user_id, quest_id, status) VALUES (%s, %s, 'active')",
                (session.user_id, quest_id)
            )
        
        return {
            'type': 'xt',
            'cmd': 'qa',
            'room_id': room_id,
            'data': {
                'EC': self.ALL_OK
            }
        }
    
    async def quest_spend(self, session: Session, room_id: int, params: Dict[str, Any]) -> Dict[str, Any]:
        """Handle quest spend command (qsp)"""
        return {
            'type': 'xt',
            'cmd': 'qsp',
            'room_id': room_id,
            'data': {
                'EC': self.ALL_OK
            }
        }
    
    # Daily check-in commands
    async def checkin_show(self, session: Session, room_id: int, params: Dict[str, Any]) -> Dict[str, Any]:
        """Handle checkin show command (cis)"""
        return {
            'type': 'xt',
            'cmd': 'cis',
            'room_id': room_id,
            'data': {
                'EC': self.ALL_OK,
                'DAY': 1,  # Current day
                'COLLECTED': False
            }
        }
    
    async def checkin_checkin(self, session: Session, room_id: int, params: Dict[str, Any]) -> Dict[str, Any]:
        """Handle checkin command (cih)"""
        return {
            'type': 'xt',
            'cmd': 'cih',
            'room_id': room_id,
            'data': {
                'EC': self.ALL_OK
            }
        }
    
    async def checkin_collect(self, session: Session, room_id: int, params: Dict[str, Any]) -> Dict[str, Any]:
        """Handle checkin collect command (cic)"""
        return {
            'type': 'xt',
            'cmd': 'cic',
            'room_id': room_id,
            'data': {
                'EC': self.ALL_OK
            }
        }
    
    # In-game event commands
    async def ingameevent_progress(self, session: Session, room_id: int, params: Dict[str, Any]) -> Dict[str, Any]:
        """Handle in-game event progress command (iep)"""
        return {
            'type': 'xt',
            'cmd': 'iep',
            'room_id': room_id,
            'data': {
                'EC': self.ALL_OK
            }
        }
    
    async def ingameevent_wrackedcarrier_confirm(self, session: Session, room_id: int, params: Dict[str, Any]) -> Dict[str, Any]:
        """Handle wrecked carrier confirm command (iewc)"""
        return {
            'type': 'xt',
            'cmd': 'iewc',
            'room_id': room_id,
            'data': {
                'EC': self.ALL_OK
            }
        }

