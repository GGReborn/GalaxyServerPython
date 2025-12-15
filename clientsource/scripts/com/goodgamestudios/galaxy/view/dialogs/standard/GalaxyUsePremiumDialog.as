package com.goodgamestudios.galaxy.view.dialogs.standard
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.model.components.PremiumButtonModel;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyDialog;
   import com.goodgamestudios.galaxy.view.dialogs.standard.properties.GalaxyUsePremiumDialogProperties;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class GalaxyUsePremiumDialog extends GalaxyDialog
   {
      
      public static const NAME:String = "GalaxyUsePremiumDialog";
      
      private var premiumButton:PremiumButtonModel;
      
      public function GalaxyUsePremiumDialog(param1:Sprite)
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
         if(this.premiumProperties.titleParams)
         {
            textFieldManager.saveAndSetText(this.premiumDialog.txt_title,this.premiumProperties.title,this.premiumProperties.titleParams);
         }
         else
         {
            textFieldManager.saveAndSetText(this.premiumDialog.txt_title,this.premiumProperties.title);
         }
         if(this.premiumProperties.textParam)
         {
            textFieldManager.saveAndSetText(this.premiumDialog.txt_copy,this.premiumProperties.copy,this.premiumProperties.textParam);
         }
         else
         {
            textFieldManager.saveAndSetText(this.premiumDialog.txt_copy,this.premiumProperties.copy);
         }
         this.premiumDialog.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
      }
      
      override public function show() : void
      {
         super.show();
         textFieldManager.saveAndSetText(this.premiumDialog.btn_premium.textField,this.premiumProperties.buttonLabel_ok);
         this.premiumButton.premiumCosts = this.premiumProperties.premiumAmount;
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
      
      protected function get premiumProperties() : GalaxyUsePremiumDialogProperties
      {
         return properties as GalaxyUsePremiumDialogProperties;
      }
      
      protected function get premiumDialog() : UsePremiumDialog
      {
         return disp as UsePremiumDialog;
      }
   }
}

