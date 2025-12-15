package com.goodgamestudios.galaxy.model.components.quest.proxy
{
   import com.goodgamestudios.galaxy.factories.GalaxyRewardCreator;
   import com.goodgamestudios.galaxy.model.components.quest.RewardVO;
   import com.goodgamestudios.galaxy.model.components.quest.vo.DailyQuestVO;
   
   public class DailyQuestProxy extends BaseQuestProxy implements IQuestProxy, IDailyQuestProxy
   {
      
      public function DailyQuestProxy(param1:XML)
      {
         super();
         questVO = new DailyQuestVO();
         this.parseXMLElement(param1);
      }
      
      override protected function parseXMLElement(param1:XML) : void
      {
         super.parseXMLElement(param1);
         this.dailyQuestVO.sortID = parseInt(param1.attribute("sortID"));
      }
      
      override protected function parseReward(param1:String) : void
      {
         var _loc3_:RewardVO = null;
         var _loc4_:String = null;
         var _loc5_:Array = null;
         questVO.rewards = new Vector.<RewardVO>();
         var _loc2_:Array = param1.split(GalaxyRewardCreator.SEPERATOR_DOLLAR);
         if(_loc2_.length >= 1)
         {
            _loc2_.pop();
         }
         for each(_loc4_ in _loc2_)
         {
            _loc5_ = _loc4_.split(GalaxyRewardCreator.SEPERATOR_EXCLAMATION);
            _loc3_ = new RewardVO();
            _loc3_.rewardAmount = _loc5_.shift();
            _loc3_.rewardType = String(_loc5_.shift());
            questVO.rewards.push(_loc3_);
         }
      }
      
      public function get isConfirmed() : Boolean
      {
         return this.dailyQuestVO.isConfirmed;
      }
      
      public function set isConfirmed(param1:Boolean) : void
      {
         this.dailyQuestVO.isConfirmed = param1;
      }
      
      public function get sortId() : int
      {
         return this.dailyQuestVO.sortID;
      }
      
      private function get dailyQuestVO() : DailyQuestVO
      {
         return questVO as DailyQuestVO;
      }
   }
}

