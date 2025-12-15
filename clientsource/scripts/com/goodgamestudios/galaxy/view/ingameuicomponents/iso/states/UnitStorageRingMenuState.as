package com.goodgamestudios.galaxy.view.ingameuicomponents.iso.states
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.panels.unit.GalaxyUnitStoragePanel;
   import flash.events.MouseEvent;
   
   public class UnitStorageRingMenuState extends ARingMenuState implements IRingMenuState
   {
      
      public function UnitStorageRingMenuState()
      {
         super();
      }
      
      override public function initComponent() : void
      {
         super.initComponent();
         this.setStorageBtn();
      }
      
      private function setStorageBtn() : void
      {
         ringMenu.btn_special.visible = targetBuilding.build.isBuilded;
         ringMenu.btn_special.toolTipText = null;
         ringMenu.btn_special.textId = Constants_XML_Ids.RINGMENU_TT_VIEW_MILITARY;
         ringMenu.btn_special.iconHolder.replaceIcon(Icon_UnitStorageSimple);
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
               layoutManager.showPanel(GalaxyUnitStoragePanel.NAME);
               ringMenuDelegator.hide();
         }
      }
   }
}

