package com.goodgamestudios.galaxy.model.components.quest.condition
{
   public class LevelReachCondition extends AbstractCondition
   {
      
      public function LevelReachCondition()
      {
         super();
      }
      
      override public function get symbol() : Class
      {
         return Icon_Level;
      }
      
      override public function getConditionTextParams() : Array
      {
         return [requiredValue];
      }
   }
}

