package com.goodgamestudios.galaxy.model.components.quest
{
   import com.goodgamestudios.galaxy.model.components.quest.proxy.IQuestProxy;
   import com.goodgamestudios.ui.scrolllist.ScrollItemVO;
   
   public class QuestScrollItemVO extends ScrollItemVO
   {
      
      public var questProxy:IQuestProxy;
      
      public function QuestScrollItemVO()
      {
         super();
      }
   }
}

