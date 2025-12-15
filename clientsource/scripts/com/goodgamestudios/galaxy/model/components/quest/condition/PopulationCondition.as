package com.goodgamestudios.galaxy.model.components.quest.condition
{
   public class PopulationCondition extends AbstractCondition
   {
      
      public function PopulationCondition()
      {
         super();
      }
      
      override public function getConditionTextParams() : Array
      {
         return [requiredValue];
      }
      
      override public function get symbol() : Class
      {
         return Info_QuestCondition_IncreasePopulation;
      }
   }
}

