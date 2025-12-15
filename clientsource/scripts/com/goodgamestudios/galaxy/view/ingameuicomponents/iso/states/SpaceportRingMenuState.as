package com.goodgamestudios.galaxy.view.ingameuicomponents.iso.states
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.dialogs.building.GalaxyBuildingRepairAllDialog;
   import com.goodgamestudios.galaxy.view.dialogs.building.properties.GalaxyBuildingRepairAllDialogProperties;
   import com.goodgamestudios.galaxy.view.dialogs.spaceport.GalaxySpacePortInstantCooldownDialog;
   import com.goodgamestudios.galaxy.view.dialogs.spaceport.properties.GalaxySpacePortInstantDialogProperties;
   import com.goodgamestudios.galaxy.view.panels.spaceport.GalaxySpacePortPanel;
   import com.goodgamestudios.galaxy.view.panels.spaceport.GalaxySpacePortPanelProperties;
   import flash.events.MouseEvent;
   
   public class SpaceportRingMenuState extends ARingMenuState implements IRingMenuState
   {
      
      public function SpaceportRingMenuState()
      {
         super();
      }
      
      override public function initComponent() : void
      {
         super.initComponent();
         this.setSpacePortBtn();
      }
      
      private function setSpacePortBtn() : void
      {
         ringMenu.btn_special.visible = targetBuilding.build.isBuilded;
         ringMenu.btn_special.iconHolder.replaceIcon(Icon_SpacePortSimple);
         ringMenu.btn_special.textId = Constants_XML_Ids.TERMS_TRANSPORT;
         ringMenu.btn_special.toolTipText = null;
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
      
      private function onSpacePort() : void
      {
         layoutManager.ingameUIComponentManager.hideAllIngameUIComponents();
         if(GalaxyModel.stationData.isSpaceportInRepairProgress)
         {
            ringMenuDelegator.hide();
            layoutManager.showDialog(GalaxyBuildingRepairAllDialog.NAME,new GalaxyBuildingRepairAllDialogProperties());
            return;
         }
         if(GalaxyModel.spacePortData.isCooldownActive(GalaxyModel.stationData.stationID))
         {
            ringMenuDelegator.hide();
            layoutManager.showDialog(GalaxySpacePortInstantCooldownDialog.NAME,new GalaxySpacePortInstantDialogProperties(this.openSpacePortPanel,GalaxyModel.stationData.stationID));
            return;
         }
         this.openSpacePortPanel();
      }
      
      private function openSpacePortPanel() : void
      {
         layoutManager.showPanel(GalaxySpacePortPanel.NAME,new GalaxySpacePortPanelProperties(GalaxyModel.userData.userName,GalaxyModel.stationData.stationID));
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
               this.onSpacePort();
         }
      }
   }
}

