package com.goodgamestudios.galaxy.model.components.quest.condition
{
   public class BuildingBuildUpgradeStartCondition extends AbstractCondition
   {
      
      public function BuildingBuildUpgradeStartCondition()
      {
         super();
      }
      
      override public function get symbol() : Class
      {
         return Info_QuestCondition_BuildBuilding;
      }
   }
}

