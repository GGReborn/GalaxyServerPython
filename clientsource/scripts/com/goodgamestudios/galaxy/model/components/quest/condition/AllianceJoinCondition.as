package com.goodgamestudios.galaxy.model.components.quest.condition
{
   public class AllianceJoinCondition extends AbstractCondition
   {
      
      public function AllianceJoinCondition()
      {
         super();
      }
      
      override public function get symbol() : Class
      {
         return Info_QuestCondition_AddFriends as Class;
      }
   }
}

