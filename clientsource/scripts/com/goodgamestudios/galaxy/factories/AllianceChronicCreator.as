package com.goodgamestudios.galaxy.factories
{
   import com.goodgamestudios.galaxy.constants.Constants_Alliance;
   import com.goodgamestudios.galaxy.model.components.alliance.proxy.AllianceActionActorChronicProxy;
   import com.goodgamestudios.galaxy.model.components.alliance.proxy.AllianceActionChronicProxy;
   import com.goodgamestudios.galaxy.model.components.alliance.proxy.AllianceCashChronicProxy;
   import com.goodgamestudios.galaxy.model.components.alliance.proxy.DiplomacyChronicProxy;
   import com.goodgamestudios.galaxy.model.components.alliance.proxy.IAllianceChronicProxy;
   import com.goodgamestudios.galaxy.model.components.alliance.proxy.UserActionChronicProxy;
   import flash.utils.Dictionary;
   
   public class AllianceChronicCreator
   {
      
      private var chronicClassMap:Dictionary;
      
      public function AllianceChronicCreator()
      {
         super();
         this.chronicClassMap = new Dictionary();
         this.chronicClassMap[Constants_Alliance.CHRONIC_ALLIANCE_ACTIONS] = AllianceActionChronicProxy;
         this.chronicClassMap[Constants_Alliance.CHRONIC_ALLIANCE_CASH] = AllianceCashChronicProxy;
         this.chronicClassMap[Constants_Alliance.CHRONIC_USER_ACTIONS] = UserActionChronicProxy;
         this.chronicClassMap[Constants_Alliance.CHRONIC_DIPLOMACY] = DiplomacyChronicProxy;
         this.chronicClassMap[Constants_Alliance.CHRONIC_ALLIANCE_ACTIONS_ACTOR] = AllianceActionActorChronicProxy;
      }
      
      public function create(param1:Object) : IAllianceChronicProxy
      {
         var _loc2_:String = param1.CTID;
         var _loc3_:int = int(_loc2_.substr(0,2));
         var _loc4_:Class = this.chronicClassMap[_loc3_] as Class;
         return new _loc4_(param1);
      }
   }
}

