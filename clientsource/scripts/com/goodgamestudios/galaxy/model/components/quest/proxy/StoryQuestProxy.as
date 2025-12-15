package com.goodgamestudios.galaxy.model.components.quest.proxy
{
   import com.goodgamestudios.galaxy.model.components.quest.starter.StarterItemVO;
   import com.goodgamestudios.galaxy.model.components.quest.text.QuestTextStrategy;
   
   public class StoryQuestProxy extends BaseQuestProxy implements IQuestProxy
   {
      
      public function StoryQuestProxy(param1:XML)
      {
         super();
         this.parseXMLElement(param1);
      }
      
      override protected function parseXMLElement(param1:XML) : void
      {
         super.parseXMLElement(param1);
         questVO.starterWodId = parseInt(param1.attribute("starterWodID"));
         parseNPCStoryIDs(String(param1.attribute("npcStory")));
         _questTextStrategy = new QuestTextStrategy(textId);
      }
      
      public function get starterWodId() : int
      {
         return questVO.starterWodId;
      }
      
      public function addStarterItemVOList(param1:Vector.<StarterItemVO>) : void
      {
         questVO.starterVOList = param1;
      }
      
      public function get starterVOList() : Vector.<StarterItemVO>
      {
         return questVO.starterVOList;
      }
   }
}

