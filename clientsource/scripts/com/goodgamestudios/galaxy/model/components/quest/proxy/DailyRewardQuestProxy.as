package com.goodgamestudios.galaxy.model.components.quest.proxy
{
   import com.goodgamestudios.galaxy.model.components.quest.vo.DailyQuestVO;
   
   public class DailyRewardQuestProxy extends BaseQuestProxy implements IQuestProxy, IDailyQuestProxy
   {
      
      public function DailyRewardQuestProxy(param1:XML)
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
      
      public function get isConfirmed() : Boolean
      {
         return this.dailyQuestVO.isConfirmed;
      }
      
      public function get sortId() : int
      {
         return this.dailyQuestVO.sortID;
      }
      
      public function set isConfirmed(param1:Boolean) : void
      {
         this.dailyQuestVO.isConfirmed = param1;
      }
      
      private function get dailyQuestVO() : DailyQuestVO
      {
         return questVO as DailyQuestVO;
      }
   }
}

