package com.goodgamestudios.galaxy.view.panels.alliance.externalalliance.sublayers
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.components.GalaxyFlashUIComponent;
   import com.goodgamestudios.galaxy.view.dialogs.alliance.GalaxySendAllianceApplicationDialog;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   
   public class GalaxyAllianceExternalMailComponent extends GalaxyFlashUIComponent
   {
      
      public function GalaxyAllianceExternalMailComponent(param1:DisplayObject)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         this.component.btn_apply_for_membership.toolTipText = Constants_XML_Ids.ALLIANCEINFO_TT_MEMBER_REQUEST;
      }
      
      override public function addEventsOnInit() : void
      {
         super.addEventsOnInit();
         GalaxyModel.externalAllianceData.externalInfoLoadedSignal.add(this.onExternalInfoLoaded);
      }
      
      override public function removeEventsOnDestroy() : void
      {
         super.removeEventsOnDestroy();
         GalaxyModel.externalAllianceData.externalInfoLoadedSignal.remove(this.onExternalInfoLoaded);
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         if(param1.target is BasicButton && !(param1.target as BasicButton).enabled)
         {
            return;
         }
         switch(param1.target)
         {
            case this.component.btn_apply_for_membership:
               this.onApplyForMemberShip();
         }
      }
      
      private function onApplyForMemberShip() : void
      {
         layoutManager.showDialog(GalaxySendAllianceApplicationDialog.NAME);
      }
      
      private function setApplyMemberShipBtn() : void
      {
         if(GalaxyModel.externalAllianceData.faction == GalaxyModel.ownerData.getOwnInfoVO().factionId)
         {
            if(GalaxyModel.externalAllianceData.isAcceptingRequests)
            {
               this.component.btn_apply_for_membership.enableButton = true;
               this.component.btn_apply_for_membership.toolTipText = Constants_XML_Ids.ALLIANCEINFO_COPY_MEMBER_REQUEST;
            }
            else
            {
               this.component.btn_apply_for_membership.enableButton = false;
               this.component.btn_apply_for_membership.toolTipText = Constants_XML_Ids.ALLIANCEINFO_TT_MEMBER_REQUEST_LOCKED_FULL;
            }
         }
         else
         {
            this.component.btn_apply_for_membership.enableButton = false;
            this.component.btn_apply_for_membership.toolTipText = Constants_XML_Ids.ALLIANCEINFO_TT_MEMBER_REQUEST_LOCKED_FACTION;
         }
      }
      
      private function onExternalInfoLoaded() : void
      {
         this.setApplyMemberShipBtn();
      }
      
      private function get component() : AllianceExternalInfoPanel
      {
         return disp as AllianceExternalInfoPanel;
      }
   }
}

