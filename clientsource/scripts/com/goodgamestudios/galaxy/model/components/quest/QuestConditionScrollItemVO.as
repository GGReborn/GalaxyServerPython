package com.goodgamestudios.galaxy.model.components.quest
{
   import com.goodgamestudios.galaxy.model.components.quest.condition.AbstractCondition;
   import com.goodgamestudios.ui.scrolllist.ScrollItemVO;
   
   public class QuestConditionScrollItemVO extends ScrollItemVO
   {
      
      public var condition:AbstractCondition;
      
      public function QuestConditionScrollItemVO()
      {
         super();
      }
   }
}

