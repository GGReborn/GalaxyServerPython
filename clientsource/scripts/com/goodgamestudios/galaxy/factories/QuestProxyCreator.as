package com.goodgamestudios.galaxy.factories
{
   import com.goodgamestudios.galaxy.constants.Constants_Quest;
   import com.goodgamestudios.galaxy.model.components.quest.proxy.DailyQuestProxy;
   import com.goodgamestudios.galaxy.model.components.quest.proxy.DailyRewardQuestProxy;
   import com.goodgamestudios.galaxy.model.components.quest.proxy.IQuestProxy;
   import com.goodgamestudios.galaxy.model.components.quest.proxy.StandardQuestProxy;
   import com.goodgamestudios.galaxy.model.components.quest.proxy.StarterQuestProxy;
   import com.goodgamestudios.galaxy.model.components.quest.proxy.StoryQuestProxy;
   import flash.utils.Dictionary;
   
   public class QuestProxyCreator
   {
      
      private var questList:Dictionary;
      
      public function QuestProxyCreator()
      {
         super();
         this.init();
      }
      
      private function init() : void
      {
         this.questList = new Dictionary();
         this.questList[Constants_Quest.MISSIONTYPE_STANDARD] = StandardQuestProxy;
         this.questList[Constants_Quest.MISSIONTYPE_STORY] = StoryQuestProxy;
         this.questList[Constants_Quest.MISSIONTYPE_STARTER] = StarterQuestProxy;
         this.questList[Constants_Quest.MISSIONTYPE_DAILY_CONDITION] = DailyQuestProxy;
         this.questList[Constants_Quest.MISSIONTYPE_DAILY_REWARD] = DailyRewardQuestProxy;
      }
      
      public function create(param1:XML) : IQuestProxy
      {
         var _loc2_:String = String(param1.attribute("questType"));
         return new this.questList[_loc2_](param1);
      }
   }
}

