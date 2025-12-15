package com.goodgamestudios.galaxy.view.dialogs.mailverification
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.SharedBalancing;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyDialog;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class GalaxyMailVerificationConfirmedDialog extends GalaxyDialog
   {
      
      public static const NAME:String = "GalaxyMailVerificationConfirmedDialog";
      
      public function GalaxyMailVerificationConfirmedDialog(param1:Sprite)
      {
         super(param1);
      }
      
      override protected function applyProperties() : void
      {
         textFieldManager.saveAndSetText(this.notificationDialog.txt_title,Constants_XML_Ids.EMAILVERIFICATION_COPY_ICON);
         textFieldManager.saveAndSetText(this.notificationDialog.txt_copy,Constants_XML_Ids.EMAILVERIFICATION_COPY_VERIFICATION_SUCCESS);
         textFieldManager.setText(this.notificationDialog.txt_amount,SharedBalancing.EMAIL_VALIDATION_PREMIUM.toString());
         this.notificationDialog.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
         this.notificationDialog.reward.icon_premium.toolTipText = Constants_XML_Ids.TERMS_TT_PREMIUM_CURRENCY;
         this.notificationDialog.btn_ok.toolTipText = GenericTextIds.BUTTON_OKAY;
      }
      
      override public function show() : void
      {
         super.show();
         textFieldManager.saveAndSetText(this.notificationDialog.btn_ok.textField,GenericTextIds.BUTTON_OKAY);
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         switch(param1.target)
         {
            case this.notificationDialog.btn_close:
            case this.notificationDialog.btn_ok:
               hide();
         }
      }
      
      protected function get notificationDialog() : MailVerificationConfirmedDialog
      {
         return disp as MailVerificationConfirmedDialog;
      }
   }
}

