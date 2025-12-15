package com.goodgamestudios.galaxy.view.dialogs.alliance
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.controller.commandVO.alliance.C2SAllianceEffectIncreaseVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.PremiumButtonModel;
   import com.goodgamestudios.galaxy.model.components.alliance.vo.AllianceEffectVO;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyDialog;
   import com.goodgamestudios.galaxy.view.dialogs.alliance.properties.GalaxyAllianceEqualizeResourcesDialogProperties;
   import com.goodgamestudios.galaxy.view.dialogs.notenough.GalaxyNotEnoughPremiumDialog;
   import com.goodgamestudios.galaxy.view.dialogs.standard.properties.GalaxyStandardYesNoDialogProperties;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class GalaxyAllianceCompensatePremiumForEffectDialog extends GalaxyDialog
   {
      
      public static const NAME:String = "GalaxyAllianceCompensatePremiumForEffectDialog";
      
      private var premiumButton:PremiumButtonModel;
      
      public function GalaxyAllianceCompensatePremiumForEffectDialog(param1:Sprite)
      {
         super(param1);
         this.premiumButton = new PremiumButtonModel(this.dialog.btn_confirm_premium);
      }
      
      override protected function init() : void
      {
         super.init();
         textFieldManager.saveAndSetText(this.dialog.txt_title,Constants_XML_Ids.REQUEST_TITLE_ALLIANCE_FUNDS_NOT_ENOUGH_PREMIUM);
         textFieldManager.saveAndSetText(this.dialog.txt_copy_request,Constants_XML_Ids.REQUEST_COPY_ALLIANCE_FUNDS_NOT_ENOUGH_RESOURCES_REQUEST);
         textFieldManager.saveAndSetText(this.dialog.txt_copy,Constants_XML_Ids.REQUEST_COPY_ALLIANCE_FUNDS_NOT_ENOUGH_PREMIUM);
         textFieldManager.saveAndSetText(this.dialog.txt_missing,Constants_XML_Ids.ALERT_COPY_MISSING_PREMIUM);
         this.dialog.btn_confirm_premium.toolTipText = Constants_XML_Ids.REQUEST_TT_MISSING_RESOURCES_PREMIUM_EXECUTE;
         this.dialog.btn_cancel.toolTipText = GenericTextIds.BUTTON_CANCEL;
         this.dialog.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
         this.dialog.btn_confirm.visible = false;
      }
      
      override public function show() : void
      {
         super.show();
         textFieldManager.saveAndSetText(this.dialog.btn_confirm_premium.textField,Constants_XML_Ids.REQUEST_BTN_MISSING_RESOURCES_PREMIUM_EXECUTE);
         textFieldManager.saveAndSetText(this.dialog.btn_cancel.textField,GenericTextIds.BUTTON_CANCEL);
         this.updateCosts();
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         GalaxyModel.costsData.primeOfferStartedSignal.add(this.updateCosts);
         GalaxyModel.costsData.primeOfferEndedSignal.add(this.updateCosts);
      }
      
      override public function removeEventsOnHide() : void
      {
         super.removeEventsOnHide();
         GalaxyModel.costsData.primeOfferStartedSignal.remove(this.updateCosts);
         GalaxyModel.costsData.primeOfferEndedSignal.remove(this.updateCosts);
      }
      
      override public function destroy() : void
      {
         super.destroy();
         this.premiumButton.destroy();
      }
      
      private function updateCosts() : void
      {
         var _loc1_:String = this.equalizeProperties.effectType;
         var _loc2_:AllianceEffectVO = GalaxyModel.ownAllianceData.getNextHigherEffectByType(_loc1_);
         var _loc3_:Number = Math.max(Math.ceil(GalaxyModel.costsData.getFinalCostsPremium(_loc2_.costPremium)) - GalaxyModel.ownAllianceData.donatedPremium,0);
         this.dialog.value1.visible = false;
         this.dialog.value2.visible = false;
         textFieldManager.setText(this.dialog.value0.txt_value,String(_loc3_));
         this.dialog.value0.icon_value.replaceIcon(Icon_Premium);
         this.premiumButton.modifyForDisplay(-GalaxyModel.ownAllianceData.donatedPremium);
         this.premiumButton.premiumCosts = _loc2_.costPremium;
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         switch(param1.target)
         {
            case this.dialog.btn_confirm_premium:
               this.onConfirm();
               hide();
               break;
            case this.dialog.btn_cancel:
               hide();
               break;
            case this.dialog.btn_close:
               hide();
         }
      }
      
      private function onConfirm() : void
      {
         var _loc1_:String = this.equalizeProperties.effectType;
         var _loc2_:AllianceEffectVO = GalaxyModel.ownAllianceData.getNextHigherEffectByType(_loc1_);
         var _loc3_:Number = Math.max(Math.ceil(GalaxyModel.costsData.getFinalCostsPremium(_loc2_.costPremium)) - GalaxyModel.ownAllianceData.donatedPremium,0);
         var _loc4_:* = GalaxyModel.userData.premium >= _loc3_;
         if(_loc4_)
         {
            this.sendCommand();
         }
         else
         {
            layoutManager.showDialog(GalaxyNotEnoughPremiumDialog.NAME,new GalaxyStandardYesNoDialogProperties(Constants_XML_Ids.WARNING_TITLE_NOT_ENOUGH_PREMIUM,Constants_XML_Ids.WARNING_COPY_NOT_ENOUGH_PREMIUM,controller.onClickMoreMoney,null,null,GenericTextIds.BUTTON_YES,GenericTextIds.BUTTON_CLOSE));
         }
      }
      
      private function sendCommand() : void
      {
         var _loc1_:String = this.equalizeProperties.effectType;
         var _loc2_:AllianceEffectVO = GalaxyModel.ownAllianceData.getNextHigherEffectByType(_loc1_);
         var _loc3_:Object = new Object();
         _loc3_.WID = _loc2_.wodID;
         _loc3_.C = true;
         _loc3_.UAP = false;
         _loc3_.PWP = true;
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SAllianceEffectIncreaseVO(_loc3_));
      }
      
      public function get equalizeProperties() : GalaxyAllianceEqualizeResourcesDialogProperties
      {
         return properties as GalaxyAllianceEqualizeResourcesDialogProperties;
      }
      
      public function get dialog() : AllianceCompensateDialog
      {
         return disp as AllianceCompensateDialog;
      }
   }
}

