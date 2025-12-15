package com.goodgamestudios.galaxy.model.components.quest.proxy
{
   import com.goodgamestudios.galaxy.model.components.quest.text.GenericQuestTextStrategy;
   
   public class StandardQuestProxy extends BaseQuestProxy implements IQuestProxy
   {
      
      public function StandardQuestProxy(param1:XML)
      {
         super();
         this.parseXMLElement(param1);
      }
      
      override protected function parseXMLElement(param1:XML) : void
      {
         super.parseXMLElement(param1);
         _questTextStrategy = new GenericQuestTextStrategy(textId);
      }
   }
}

