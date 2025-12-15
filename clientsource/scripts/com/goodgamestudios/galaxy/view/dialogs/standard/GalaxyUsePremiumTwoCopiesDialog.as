package com.goodgamestudios.galaxy.view.dialogs.standard
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.model.components.PremiumButtonModel;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyDialog;
   import com.goodgamestudios.galaxy.view.dialogs.standard.properties.GalaxyUsePremiumTwoCopiesDialogProperties;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class GalaxyUsePremiumTwoCopiesDialog extends GalaxyDialog
   {
      
      public static const NAME:String = "GalaxyUsePremiumTwoCopiesDialog";
      
      private var premiumButton:PremiumButtonModel;
      
      public function GalaxyUsePremiumTwoCopiesDialog(param1:Sprite)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         this.premiumButton = new PremiumButtonModel(this.premiumDialog.btn_premium);
      }
      
      override protected function applyProperties() : void
      {
         textFieldManager.saveAndSetText(this.premiumDialog.txt_title,this.premiumProperties.title);
         if(this.premiumProperties.textParam)
         {
            textFieldManager.saveAndSetText(this.premiumDialog.txt_copy1,this.premiumProperties.copy,this.premiumProperties.textParam);
         }
         else
         {
            textFieldManager.saveAndSetText(this.premiumDialog.txt_copy1,this.premiumProperties.copy);
         }
         if(this.premiumProperties.textParam2)
         {
            textFieldManager.saveAndSetText(this.premiumDialog.txt_copy2,this.premiumProperties.copy2,this.premiumProperties.textParam2);
         }
         else
         {
            textFieldManager.saveAndSetText(this.premiumDialog.txt_copy2,this.premiumProperties.copy2);
         }
         this.premiumDialog.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
      }
      
      override public function show() : void
      {
         super.show();
         textFieldManager.saveAndSetText(this.premiumDialog.btn_premium.textField,this.premiumProperties.buttonLabel_ok);
         this.premiumButton.premiumCosts = this.premiumProperties.premiumAmount;
         this.premiumDialog.btn_premium.toolTipText = this.premiumProperties.btnToolTipText;
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         switch(param1.target)
         {
            case this.premiumDialog.btn_premium:
               if(this.premiumProperties.functionOk != null)
               {
                  this.premiumProperties.functionOk();
               }
               hide();
               break;
            case this.premiumDialog.btn_close:
               hide();
         }
      }
      
      override public function destroy() : void
      {
         super.destroy();
         this.premiumButton.destroy();
      }
      
      protected function get premiumProperties() : GalaxyUsePremiumTwoCopiesDialogProperties
      {
         return properties as GalaxyUsePremiumTwoCopiesDialogProperties;
      }
      
      protected function get premiumDialog() : UsePremiumTwoCopiesDialog
      {
         return disp as UsePremiumTwoCopiesDialog;
      }
   }
}

