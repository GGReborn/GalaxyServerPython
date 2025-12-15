package com.goodgamestudios.galaxy.factories
{
   import com.goodgamestudios.galaxy.constants.Constants_Quest;
   import com.goodgamestudios.galaxy.model.components.quest.condition.*;
   import com.goodgamestudios.utils.DictionaryUtil;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   
   public class ConditionCreator
   {
      
      public static const SEPERATOR_DOLLAR:String = "$";
      
      public static const SEPERATOR_EXCLAMATION:String = "!";
      
      public static const SEPERATOR_COLON:String = ":";
      
      private var conditionDict:Dictionary;
      
      public function ConditionCreator()
      {
         super();
         this.createConditionDict();
      }
      
      public function create(param1:String) : AbstractCondition
      {
         var _loc2_:AbstractCondition = null;
         if(DictionaryUtil.containsKey(this.conditionDict,param1))
         {
            _loc2_ = new this.conditionDict[param1]() as AbstractCondition;
         }
         else
         {
            _loc2_ = new AbstractCondition();
         }
         return _loc2_;
      }
      
      private function createConditionDict() : void
      {
         this.conditionDict = new Dictionary();
         this.conditionDict[Constants_Quest.ALLI_JOIN] = AllianceJoinCondition;
         this.conditionDict[Constants_Quest.ALLI_WATCH_BATTLE] = BattleWatchCondition;
         this.conditionDict[Constants_Quest.BATTLE_ATTACK] = BattleAttackCondition;
         this.conditionDict[Constants_Quest.BATTLE_DEFEAT] = BattleDefeatCondition;
         this.conditionDict[Constants_Quest.BATTLE_DESTROY_BUILDING] = BattleDestroyBuildingCondition;
         this.conditionDict[Constants_Quest.BATTLE_OBTAIN_RESOURCE] = BattleObtainResourceCondition;
         this.conditionDict[Constants_Quest.BATTLE_USE_RANGE] = BattleUseRangeCondition;
         this.conditionDict[Constants_Quest.BUILDING_BOOST] = BuildingBoostCondition;
         this.conditionDict[Constants_Quest.BUILDING_BUILD_UPGRADE] = BuildingBuildUpgradeCondition;
         this.conditionDict[Constants_Quest.POPULATION] = PopulationCondition;
         this.conditionDict[Constants_Quest.RESEARCH] = ResearchCondition;
         this.conditionDict[Constants_Quest.RESOURCE_PRODUCE] = ResourceProduceCondition;
         this.conditionDict[Constants_Quest.RESOURCE_SEND] = ResourceSendCondition;
         this.conditionDict[Constants_Quest.RESOURCE_SPEND] = ResourceSpendCondition;
         this.conditionDict[Constants_Quest.SPY] = SpyCondition;
         this.conditionDict[Constants_Quest.UNITS_OWN] = UnitsOwnCondition;
         this.conditionDict[Constants_Quest.UNITS_RECRUTE] = UnitsRecruteCondition;
         this.conditionDict[Constants_Quest.ACCOMPLISHED] = AccomplishedCondition;
         this.conditionDict[Constants_Quest.EXPAND_GROUND] = ExpandGroundCondition;
         this.conditionDict[Constants_Quest.EXTRAMODULE_OWN] = ExtraModuleOwnCondition;
         this.conditionDict[Constants_Quest.BUILDING_BUILD_UPGRADE_START] = BuildingBuildUpgradeStartCondition;
         this.conditionDict[Constants_Quest.RESEARCH_START] = ResearchStartCondition;
         this.conditionDict[Constants_Quest.LEVEL_REACH] = LevelReachCondition;
         this.conditionDict[Constants_Quest.UNITS_RECRUTE_SUDDENLY] = UnitsRecruteSuddenlyCondition;
         this.conditionDict[Constants_Quest.RESOURCE_USE] = ResourceUseCondition;
         this.conditionDict[Constants_Quest.BATTLE_USE_UNIT] = BattleUseUnitCondition;
         this.conditionDict[Constants_Quest.BATTLE_OBTAIN_RESOURCE_ONCE] = BattleObtainResourceOnceCondition;
         this.conditionDict[Constants_Quest.ALLI_CHAT] = AlliChatCondition;
         this.conditionDict[Constants_Quest.ALLI_DONATE] = AlliDonateCondition;
         this.conditionDict[Constants_Quest.BUILDING_MOVE] = BuildingMoveCondition;
         this.conditionDict[Constants_Quest.DAILY_QUEST_POINTS_OWN] = DailyQuestPointsOwnCondition;
         this.conditionDict[Constants_Quest.GLOBAL_INVENTORY_USE] = GlobalInventoryUseCondition;
         this.conditionDict[Constants_Quest.UNITS_RECRUTE_PREFERRED] = UnitsRecrutePreferredCondition;
         this.conditionDict[Constants_Quest.XP] = XPCondition;
      }
   }
}

