package com.goodgamestudios.galaxy.model.components.quest.condition
{
   public class ExpandGroundCondition extends AbstractCondition
   {
      
      public function ExpandGroundCondition()
      {
         super();
      }
      
      override public function parseCondition(param1:Array) : void
      {
         super.parseCondition(param1);
         requiredValue = requiredValue - 1;
      }
      
      override public function set progress(param1:Number) : void
      {
         if(isDone)
         {
            super.progress = param1;
         }
         else
         {
            super.progress = param1 - 1;
         }
      }
      
      override public function get symbol() : Class
      {
         return Info_QuestCondition_ExpandBase;
      }
   }
}

