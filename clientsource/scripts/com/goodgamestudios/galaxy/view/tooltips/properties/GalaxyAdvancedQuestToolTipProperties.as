package com.goodgamestudios.galaxy.view.tooltips.properties
{
   import com.goodgamestudios.basic.view.BasicProperties;
   import com.goodgamestudios.galaxy.model.components.quest.proxy.IQuestProxy;
   
   public class GalaxyAdvancedQuestToolTipProperties extends BasicProperties
   {
      
      public var questProxy:IQuestProxy;
      
      public function GalaxyAdvancedQuestToolTipProperties(param1:IQuestProxy)
      {
         super();
         this.questProxy = param1;
      }
   }
}

