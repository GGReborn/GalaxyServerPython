package com.goodgamestudios.galaxy.model.components.alliance.proxy
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.AllianceEffectType;
   import flash.utils.Dictionary;
   
   public class AllianceCashChronicProxy extends BaseAllianceChronicProxy implements IAllianceChronicProxy
   {
      
      public function AllianceCashChronicProxy(param1:Object)
      {
         var _loc2_:int = 0;
         super(param1);
         _chronicVO.playerName = param1.ACPN;
         if(_chronicVO.id == 303)
         {
            _loc2_ = parseInt(textParams[0]);
            textParams[0] = this.createAllianceBoosterTextIDByID(_loc2_);
         }
      }
      
      private function createAllianceBoosterTextIDByID(param1:int) : String
      {
         var _loc2_:Dictionary = new Dictionary();
         _loc2_[AllianceEffectType.MEMBER_LIMIT] = "member_limit";
         _loc2_[AllianceEffectType.BONUS_BATTLE_XP] = "bonus_battle_xp";
         _loc2_[AllianceEffectType.BONUS_DAMAGE] = "bonus_damage";
         _loc2_[AllianceEffectType.BONUS_SHIELD] = "bonus_shield";
         _loc2_[AllianceEffectType.TIME_BONUS_UNIT_PRODUCTION] = "time_bonus_unit_production";
         _loc2_[AllianceEffectType.TIME_BONUS_RESEARCH] = "time_bonus_research";
         _loc2_[AllianceEffectType.TIME_BONUS_BUILDING_BUILD] = "time_bonus_building_build";
         _loc2_[AllianceEffectType.BONUS_HONOR] = "bonus_honor";
         return Constants_XML_Ids.ALLIANCEMENU_COPY_FUNDS + _loc2_[param1];
      }
   }
}

