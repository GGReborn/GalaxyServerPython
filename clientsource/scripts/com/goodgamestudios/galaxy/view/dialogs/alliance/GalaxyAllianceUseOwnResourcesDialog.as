package com.goodgamestudios.galaxy.view.dialogs.alliance
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.PremiumButtonModel;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyDialog;
   import com.goodgamestudios.galaxy.view.dialogs.properties.GalaxyUseAdditionalPremiumDialogProperties;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class GalaxyAllianceUseOwnResourcesDialog extends GalaxyDialog
   {
      
      public static const NAME:String = "GalaxyAllianceUseOwnResourcesDialog";
      
      private var premiumButton:PremiumButtonModel;
      
      public function GalaxyAllianceUseOwnResourcesDialog(param1:Sprite)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         textFieldManager.saveAndSetText(this.dialog.txt_title,Constants_XML_Ids.REQUEST_TITLE_ALLIANCE_FUNDS_NOT_ENOUGH_RESOURCES);
         textFieldManager.saveAndSetText(this.dialog.txt_copy_request,Constants_XML_Ids.REQUEST_COPY_ALLIANCE_FUNDS_NOT_ENOUGH_RESOURCES_REQUEST);
         textFieldManager.saveAndSetText(this.dialog.txt_copy,Constants_XML_Ids.REQUEST_COPY_ALLIANCE_FUNDS_NOT_ENOUGH_RESOURCES);
         textFieldManager.saveAndSetText(this.dialog.txt_missing,Constants_XML_Ids.ALERT_COPY_MISSING_RESOURCES);
         this.dialog.btn_confirm.toolTipText = Constants_XML_Ids.REQUEST_TT_MISSING_RESOURCES_PREMIUM_EXECUTE;
         this.dialog.btn_confirm_premium.toolTipText = Constants_XML_Ids.REQUEST_TT_MISSING_RESOURCES_PREMIUM_EXECUTE;
         this.premiumButton = new PremiumButtonModel(this.dialog.btn_confirm_premium);
      }
      
      override public function show() : void
      {
         super.show();
         textFieldManager.saveAndSetText(this.dialog.btn_cancel.textField,GenericTextIds.BUTTON_CANCEL);
         this.dialog.btn_cancel.toolTipText = GenericTextIds.BUTTON_CANCEL;
         this.dialog.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
         var _loc1_:int = this.dialogProperties.shopComponent.modifiedCostPremium - GalaxyModel.ownAllianceData.donatedPremium;
         if(_loc1_ > 0)
         {
            this.dialog.btn_confirm.visible = false;
            this.dialog.btn_confirm_premium.visible = true;
            textFieldManager.saveAndSetText(this.dialog.btn_confirm_premium.textField,Constants_XML_Ids.REQUEST_BTN_MISSING_RESOURCES_PREMIUM_EXECUTE);
            this.premiumButton.modifyForDisplay(-GalaxyModel.ownAllianceData.donatedPremium);
            this.premiumButton.premiumCosts = this.dialogProperties.shopComponent.costPremium;
         }
         else
         {
            this.dialog.btn_confirm.visible = true;
            this.dialog.btn_confirm_premium.visible = false;
            textFieldManager.saveAndSetText(this.dialog.btn_confirm.textField,Constants_XML_Ids.REQUEST_BTN_MISSING_RESOURCES_PREMIUM_EXECUTE);
         }
         textFieldManager.setText(this.dialog.value0.txt_value,String(_loc1_));
         this.dialog.value0.icon_value.replaceIcon(Icon_Premium);
      }
      
      override public function destroy() : void
      {
         super.destroy();
         this.premiumButton.destroy();
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         switch(param1.target)
         {
            case this.dialog.btn_confirm:
            case this.dialog.btn_confirm_premium:
               if(this.dialogProperties.functionConfirm != null)
               {
                  this.dialogProperties.functionConfirm(this.dialogProperties.useAdditionalPremium,this.dialogProperties.instant);
               }
               hide();
               break;
            case this.dialog.btn_cancel:
               if(this.dialogProperties.functionAbort != null)
               {
                  this.dialogProperties.functionAbort(null);
               }
               hide();
               break;
            case this.dialog.btn_close:
               hide();
         }
      }
      
      public function get dialogProperties() : GalaxyUseAdditionalPremiumDialogProperties
      {
         return properties as GalaxyUseAdditionalPremiumDialogProperties;
      }
      
      public function get dialog() : AllianceCompensateDialog
      {
         return disp as AllianceCompensateDialog;
      }
   }
}

