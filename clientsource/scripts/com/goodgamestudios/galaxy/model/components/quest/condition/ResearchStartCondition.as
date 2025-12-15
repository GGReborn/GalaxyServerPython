package com.goodgamestudios.galaxy.model.components.quest.condition
{
   public class ResearchStartCondition extends AbstractCondition
   {
      
      public function ResearchStartCondition()
      {
         super();
      }
      
      override public function get symbol() : Class
      {
         return Info_QuestCondition_Research;
      }
   }
}

