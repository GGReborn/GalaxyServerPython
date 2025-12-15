package com.goodgamestudios.galaxy.view.panels.quest
{
   import flash.display.MovieClip;
   
   public class GalaxyQuestPanelTooltipConditionScrollItem extends GalaxyQuestPanelConditionScrollItem
   {
      
      public function GalaxyQuestPanelTooltipConditionScrollItem(param1:MovieClip)
      {
         super(param1);
      }
      
      override protected function get hideDonationButton() : Boolean
      {
         return true;
      }
   }
}

