package com.goodgamestudios.galaxy.view.ingameuicomponents.iso.states
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.panels.research.GalaxyResearchPanel;
   import flash.events.MouseEvent;
   
   public class TechRingMenuState extends ARingMenuState implements IRingMenuState
   {
      
      public function TechRingMenuState()
      {
         super();
      }
      
      override public function initComponent() : void
      {
         super.initComponent();
         this.setTechBtn();
      }
      
      private function setTechBtn() : void
      {
         ringMenu.btn_special.visible = true;
         ringMenu.btn_special.iconHolder.replaceIcon(Icon_ResearchSimple);
         ringMenu.btn_special.toolTipText = null;
         ringMenu.btn_special.textId = Constants_XML_Ids.RINGMENU_TT_RESEARCHMENU;
         if(targetBuilding.build.isBuilded)
         {
            if(GalaxyModel.tutorialData.active)
            {
               ringMenu.btn_special.enableButton = false;
               ringMenu.btn_special.toolTipText = Constants_XML_Ids.TUTORIAL_TT_FOLLOW_INSTRUCTIONS;
            }
            else
            {
               ringMenu.btn_special.enableButton = true;
            }
         }
         else
         {
            ringMenu.btn_special.visible = false;
         }
      }
      
      private function onResearch() : void
      {
         if(targetBuilding.build.inRepairProgress)
         {
            repairAll(false,true);
         }
         else
         {
            layoutManager.showPanel(GalaxyResearchPanel.NAME);
         }
      }
      
      override protected function setBoosterButton() : void
      {
         ringMenu.btn_booster.toolTipText = null;
         ringMenu.btn_booster.iconHolder.replaceIcon(Icon_StopWatch);
         ringMenu.btn_booster.visible = targetBuilding.build.isBuilded;
         ringMenu.btn_booster.textId = Constants_XML_Ids.PREMIUM_BONUSCATEGORY_TIME;
         super.setBoosterButton();
      }
      
      override protected function onClickRingMenu(param1:MouseEvent) : void
      {
         if(param1.target is BasicButton && !(param1.target as BasicButton).enabled)
         {
            return;
         }
         super.onClickRingMenu(param1);
         switch(param1.target)
         {
            case ringMenu.btn_special:
               this.onResearch();
               ringMenuDelegator.hide();
         }
      }
   }
}

