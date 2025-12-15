package com.goodgamestudios.galaxy.view.dialogs.spaceport
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.SharedBalancing;
   import com.goodgamestudios.galaxy.controller.commandVO.spaceport.C2SInstantCooldownVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.PremiumButtonModel;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyDialog;
   import com.goodgamestudios.galaxy.view.dialogs.notenough.GalaxyNotEnoughPremiumDialog;
   import com.goodgamestudios.galaxy.view.dialogs.spaceport.properties.GalaxySpacePortInstantDialogProperties;
   import com.goodgamestudios.galaxy.view.dialogs.standard.properties.GalaxyStandardYesNoDialogProperties;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class GalaxySpacePortInstantCooldownDialog extends GalaxyDialog
   {
      
      public static const NAME:String = "GalaxySpacePortInstantCooldownDialog";
      
      private var currentCost:int;
      
      private var premiumButton:PremiumButtonModel;
      
      public function GalaxySpacePortInstantCooldownDialog(param1:Sprite)
      {
         super(param1);
         this.premiumButton = new PremiumButtonModel(this.dialog.btn_ok);
      }
      
      override public function show() : void
      {
         super.show();
         this.setTexts();
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         GalaxyModel.spacePortData.cooldownRemainingSignal.add(this.onCooldownRemaining);
         GalaxyModel.spacePortData.cooldownFinishedSignal.add(this.onCooldownFinished);
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      override public function removeEventsOnHide() : void
      {
         GalaxyModel.spacePortData.cooldownRemainingSignal.add(this.onCooldownRemaining);
         GalaxyModel.spacePortData.cooldownFinishedSignal.remove(this.onCooldownFinished);
         super.removeEventsOnHide();
      }
      
      override public function destroy() : void
      {
         super.destroy();
         this.premiumButton.destroy();
      }
      
      private function onCooldownRemaining(param1:Array) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = int(param1[0]);
         if(this.cooldownProperties.forStationId == _loc2_)
         {
            textFieldManager.setText(this.dialog.txt_time,param1[1]);
            this.dialog.bar.scaleX = param1[2];
            _loc3_ = Math.ceil(SharedBalancing.calcPremiumForTimeInSeconds(param1[2] * SharedBalancing.SPACEPORT_LOADING_TIME,GalaxyModel.userData.userXP));
            this.premiumButton.premiumCosts = this.currentCost = _loc3_;
         }
      }
      
      private function onCooldownFinished(param1:int) : void
      {
         if(this.cooldownProperties.forStationId == param1)
         {
            this.hide();
         }
      }
      
      private function setTexts() : void
      {
         textFieldManager.saveAndSetText(this.dialog.txt_title,Constants_XML_Ids.REQUEST_TITLE_TRANSPORT_COOLDOWN);
         textFieldManager.saveAndSetText(this.dialog.txt_copy,Constants_XML_Ids.REQUEST_COPY_TRANSPORT_COOLDOWN);
         textFieldManager.saveAndSetText(this.dialog.txt_copy2,Constants_XML_Ids.REQUEST_COPY_TRANSPORT_COOLDOWN_REQUEST);
         textFieldManager.saveAndSetText(this.dialog.btn_ok.textField,Constants_XML_Ids.REQUEST_BTN_TRANSPORT_COOLDOWN_INSTANT);
         this.dialog.btn_ok.toolTipText = Constants_XML_Ids.REQUEST_TT_TRANSPORT_COOLDOWN_INSTANT;
         this.dialog.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         switch(param1.target)
         {
            case this.dialog.btn_close:
               this.hide();
               break;
            case this.dialog.btn_ok:
               this.onInstantCooldown();
         }
      }
      
      private function onInstantCooldown() : void
      {
         this.hide();
         if(GalaxyModel.userData.premium < this.currentCost)
         {
            layoutManager.showDialog(GalaxyNotEnoughPremiumDialog.NAME,new GalaxyStandardYesNoDialogProperties(Constants_XML_Ids.WARNING_TITLE_NOT_ENOUGH_PREMIUM,Constants_XML_Ids.WARNING_COPY_NOT_ENOUGH_PREMIUM,controller.onClickMoreMoney,null,null,GenericTextIds.BUTTON_YES,GenericTextIds.BUTTON_CLOSE));
            return;
         }
         var _loc1_:Object = {"SID":GalaxyModel.stationData.stationID};
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SInstantCooldownVO(_loc1_));
         if(this.cooldownProperties.onPressInstant != null)
         {
            this.cooldownProperties.onPressInstant();
         }
      }
      
      private function get dialog() : SpacePortCooldownDialog
      {
         return disp as SpacePortCooldownDialog;
      }
      
      private function get cooldownProperties() : GalaxySpacePortInstantDialogProperties
      {
         return properties as GalaxySpacePortInstantDialogProperties;
      }
   }
}

