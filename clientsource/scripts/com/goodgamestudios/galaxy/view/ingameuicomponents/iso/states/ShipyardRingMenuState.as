package com.goodgamestudios.galaxy.view.ingameuicomponents.iso.states
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.panels.unit.GalaxyUnitShopPanel;
   import flash.events.MouseEvent;
   
   public class ShipyardRingMenuState extends ARingMenuState implements IRingMenuState
   {
      
      public function ShipyardRingMenuState()
      {
         super();
      }
      
      override public function initComponent() : void
      {
         super.initComponent();
         this.setUnitConstructionBtn();
      }
      
      private function setUnitConstructionBtn() : void
      {
         ringMenu.btn_special.visible = targetBuilding.build.isBuilded;
         ringMenu.btn_special.toolTipText = null;
         ringMenu.btn_special.iconHolder.replaceIcon(Icon_UnitConstructionSimple);
         ringMenu.btn_special.textId = Constants_XML_Ids.RINGMENU_TT_UNITMENU;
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
      
      private function onUnitConstruction() : void
      {
         if(targetBuilding.build.inRepairProgress)
         {
            repairAll(false,true);
         }
         else
         {
            layoutManager.showPanel(GalaxyUnitShopPanel.NAME);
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
               this.onUnitConstruction();
               ringMenuDelegator.hide();
         }
      }
   }
}

