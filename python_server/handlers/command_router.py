"""
Command Router
Routes incoming commands to appropriate handlers.
"""

from typing import Dict, Any, Optional
from ..protocol.session import Session

# Import all handlers
from .account_handler import AccountHandler
from .station_handler import StationHandler
from .building_handler import BuildingHandler
from .battle_handler import BattleHandler
from .alliance_handler import AllianceHandler
from .quest_handler import QuestHandler
from .message_handler import MessageHandler
from .resource_handler import ResourceHandler


class CommandRouter:
    """Routes commands to appropriate handlers"""
    
    def __init__(self, database, logger):
        self.db = database
        self.logger = logger
        
        # Initialize handlers
        self.account_handler = AccountHandler(database, logger)
        self.station_handler = StationHandler(database, logger)
        self.building_handler = BuildingHandler(database, logger)
        self.battle_handler = BattleHandler(database, logger)
        self.alliance_handler = AllianceHandler(database, logger)
        self.quest_handler = QuestHandler(database, logger)
        self.message_handler = MessageHandler(database, logger)
        self.resource_handler = ResourceHandler(database, logger)
        
        # Command routing table (cmd_code -> handler_method)
        self.routes = self._build_routes()
    
    def _build_routes(self) -> Dict[str, Any]:
        """Build command routing table"""
        return {
            # Account commands
            'lli': self.account_handler.login,
            'lre': self.account_handler.register,
            'lca': self.account_handler.create_avatar,
            'lpn': self.account_handler.set_player_name,
            'lps': self.account_handler.set_station_name,
            'lpf': self.account_handler.set_faction,
            'lcp': self.account_handler.change_password,
            'lsd': self.account_handler.force_startup_data,
            'gpi': self.account_handler.get_player_identity,
            
            # Station commands
            'jaa': self.station_handler.join_station,
            'laa': self.station_handler.leave_station,
            'gaa': self.station_handler.get_stations,
            'gst': self.station_handler.get_station,
            'ssl': self.station_handler.get_sector_station_list,
            'sps': self.station_handler.search_player_stations,
            'goi': self.station_handler.get_owner_info,
            'grc': self.station_handler.get_station_resources,
            'gpa': self.station_handler.get_production_data,
            'gss': self.station_handler.get_station_shield,
            
            # Building commands
            'ebu': self.building_handler.buy_object,
            'emo': self.building_handler.move_object,
            'eup': self.building_handler.upgrade_object,
            'edo': self.building_handler.disassemble_object,
            'fco': self.building_handler.fast_complete_object,
            'cop': self.building_handler.cancel_object_progress,
            'reo': self.building_handler.repair_object,
            'ira': self.building_handler.repair_all,
            'ebe': self.building_handler.buy_expansion,
            'scl': self.building_handler.show_construction_list,
            'ucs': self.building_handler.unlock_construction_slot,
            'mci': self.building_handler.move_construction_item,
            
            # Unit commands
            'sau': self.building_handler.show_all_units,
            'ucl': self.building_handler.show_unit_construction_list,
            'suc': self.building_handler.start_unit_construction,
            'fcu': self.building_handler.fast_complete_unit,
            'cuc': self.building_handler.cancel_unit_construction,
            
            # Battle commands
            'bst': self.battle_handler.battle_start,
            'plu': self.battle_handler.place_units,
            'buw': self.battle_handler.use_weapon,
            'ubu': self.battle_handler.update_battle_unit,
            'bca': self.battle_handler.battle_cancel,
            'bsc': self.battle_handler.battle_continue,
            
            # Alliance commands
            'alf': self.alliance_handler.found_alliance,
            'aca': self.alliance_handler.change_announcement,
            'acn': self.alliance_handler.change_name,
            'acd': self.alliance_handler.change_description,
            'aim': self.alliance_handler.invite_member,
            'alm': self.alliance_handler.leave_member,
            'akm': self.alliance_handler.kick_member,
            'aps': self.alliance_handler.membership_request_sent,
            'apd': self.alliance_handler.membership_request_declined,
            'apa': self.alliance_handler.membership_request_accepted,
            'aml': self.alliance_handler.list_members,
            'ard': self.alliance_handler.resource_donation,
            'afi': self.alliance_handler.effect_increase,
            'amm': self.alliance_handler.mass_mailing,
            'aei': self.alliance_handler.external_info_request,
            'asd': self.alliance_handler.status_diplomacy,
            'ada': self.alliance_handler.diplomacy_accept,
            'alc': self.alliance_handler.list_chronic,
            'acx': self.alliance_handler.list_chat_history,
            'asc': self.alliance_handler.send_chat_message,
            'aoi': self.alliance_handler.own_info,
            'aia': self.alliance_handler.invitation_accepted,
            'amc': self.alliance_handler.memberstatus_change,
            'acr': self.alliance_handler.change_accept_request,
            'aid': self.alliance_handler.invitation_declined,
            
            # Quest commands
            'qus': self.quest_handler.show_quests,
            'qss': self.quest_handler.show_startup_quests,
            'qac': self.quest_handler.quest_accomplished,
            'qrc': self.quest_handler.quest_reward_confirmed,
            'qa': self.quest_handler.quest_activate,
            'qsp': self.quest_handler.quest_spend,
            
            # Message commands
            'sne': self.message_handler.show_messages,
            'smg': self.message_handler.send_message,
            'rms': self.message_handler.read_message,
            'dms': self.message_handler.delete_message,
            'ipl': self.message_handler.ignore_player,
            'ili': self.message_handler.ignore_list,
            
            # Resource commands
            'gtm': self.resource_handler.get_seconds_till_midnight,
            
            # Research commands
            'sri': self.building_handler.show_researched_items,
            'srs': self.building_handler.start_research,
            'fcr': self.building_handler.fast_complete_research,
            'crs': self.building_handler.cancel_research,
            'srp': self.building_handler.show_research_progress,
            
            # Module/Booster/Inventory commands
            'sbm': self.building_handler.show_bought_modules,
            'bmo': self.building_handler.buy_module,
            'bdw': self.building_handler.buy_defense_weapon,
            'bpb': self.building_handler.buy_player_booster,
            'spb': self.building_handler.show_player_booster,
            'bii': self.building_handler.buy_inventory_item,
            
            # Spaceport commands
            'spr': self.station_handler.send_resources,
            'spc': self.station_handler.instant_cooldown,
            'spp': self.station_handler.list_spaceports,
            'spt': self.station_handler.get_stations_for_player,
            
            # Portal Warp commands
            'pwd': self.station_handler.portal_warp_data,
            'pwl': self.station_handler.portal_warp_loading,
            
            # Global Inventory commands
            'gig': self.building_handler.global_inventory_get,
            'gib': self.building_handler.global_inventory_buy_slot,
            'giu': self.building_handler.global_inventory_use_item,
            'gid': self.building_handler.global_inventory_delete_item,
            'gip': self.building_handler.global_inventory_place_deco,
            'gis': self.building_handler.global_inventory_store_building,
            
            # Configurable Features commands
            'cfl': self.resource_handler.get_config_features,
            'fsh': self.resource_handler.feature_show,
            'stb': self.resource_handler.starterpacket_buy,
            
            # Daily Checkin commands
            'cis': self.quest_handler.checkin_show,
            'cih': self.quest_handler.checkin_checkin,
            'cic': self.quest_handler.checkin_collect,
            
            # Honor/Ranking commands
            'hop': self.resource_handler.honor_own_player_info,
            'hcr': self.resource_handler.honor_cycle_resttime,
            'hcf': self.resource_handler.honor_cycle_finished,
            'pal': self.resource_handler.honor_player_alltime_leaderboard,
            'pol': self.resource_handler.honor_player_oneweek_leaderboard,
            'aal': self.resource_handler.honor_alliance_alltime_leaderboard,
            'aol': self.resource_handler.honor_alliance_oneweek_leaderboard,
            'hpc': self.resource_handler.honor_past_cycles,
            'rxp': self.resource_handler.ranking_player,
            'ral': self.resource_handler.ranking_alliance,
            'hrp': self.resource_handler.honor_cycle_player_rankinglist,
            'hra': self.resource_handler.honor_cycle_alliance_rankinglist,
            
            # Ammo commands
            'ams': self.battle_handler.ammo_show,
            'amb': self.battle_handler.ammo_buy,
            'amr': self.battle_handler.ammo_autoreload,
            'amt': self.battle_handler.ammo_select,
            
            # Tutorial commands
            'tsd': self.quest_handler.tutorial_step_done,
            
            # Other commands
            'che': self.account_handler.cheat,
            'brp': self.account_handler.bug_report,
            'cfn': self.account_handler.change_faction,
            'cbn': self.account_handler.change_base_name,
            'clg': self.account_handler.change_language,
            'csr': self.station_handler.get_player_station_repairtimes,
            
            # In-game events
            'iep': self.quest_handler.ingameevent_progress,
            'iewc': self.quest_handler.ingameevent_wrackedcarrier_confirm,
            
            # Online time reward
            'ord': self.resource_handler.online_time_reward_data,
            'orp': self.resource_handler.online_time_reward_pickup,
        }
    
    async def route(self, session: Session, msg_type: str, msg_data: Dict[str, Any]) -> Optional[Dict[str, Any]]:
        """Route message to appropriate handler"""
        
        if msg_type == 'xt':
            # Extension message
            cmd = msg_data.get('cmd', '')
            room_id = msg_data.get('room_id', -1)
            params = msg_data.get('params', {})
            
            if cmd in self.routes:
                handler = self.routes[cmd]
                try:
                    return await handler(session, room_id, params)
                except Exception as e:
                    self.logger.error(f"Error handling command {cmd}: {e}", exc_info=True)
                    return self._error_response(cmd, room_id, 1, "Internal server error")
            else:
                self.logger.warning(f"Unhandled command: {cmd}")
                return self._error_response(cmd, room_id, 1, f"Unknown command: {cmd}")
        
        elif msg_type == 'sys':
            # System message
            action = msg_data.get('action', '')
            # Handle system messages (login, join room, etc.)
            # These are typically handled differently
            pass
        
        return None
    
    def _error_response(self, cmd: str, room_id: int, error_code: int, error_msg: str) -> Dict[str, Any]:
        """Generate error response"""
        return {
            'type': 'xt',
            'cmd': cmd,
            'room_id': room_id,
            'data': {
                'EC': error_code,
                'ERR': error_msg
            }
        }
