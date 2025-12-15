package com.goodgamestudios.galaxy.model.components.quest.proxy
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.components.quest.starter.StarterItemVO;
   import com.goodgamestudios.galaxy.model.components.quest.text.QuestTextStrategy;
   
   public class StarterQuestProxy extends BaseQuestProxy implements IQuestProxy
   {
      
      public function StarterQuestProxy(param1:XML)
      {
         super();
         this.parseXMLElement(param1);
      }
      
      override protected function parseXMLElement(param1:XML) : void
      {
         super.parseXMLElement(param1);
         parseNPCStoryIDs(String(param1.attribute("npcStory")));
         this.parseStarterVOList();
         _questTextStrategy = new QuestTextStrategy(textId);
      }
      
      private function parseStarterVOList() : void
      {
         var _loc1_:StarterItemVO = null;
         var _loc3_:int = 0;
         questVO.starterVOList = new Vector.<StarterItemVO>();
         var _loc2_:int = 1;
         for each(_loc3_ in questVO.npcStoryIDs)
         {
            _loc1_ = new StarterItemVO();
            _loc1_.npcID = _loc3_;
            _loc1_.textID = textId + Constants_XML_Ids.QUEST_STARTER + "_" + _loc2_;
            questVO.starterVOList.push(_loc1_);
            _loc2_++;
         }
      }
      
      public function get starterVOList() : Vector.<StarterItemVO>
      {
         return questVO.starterVOList;
      }
   }
}

