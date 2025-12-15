package com.goodgamestudios.galaxy.view.dialogs.notenough
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyDialog;
   import com.goodgamestudios.galaxy.view.dialogs.standard.properties.GalaxyStandardYesNoDialogProperties;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class GalaxyNotEnoughPremiumDialog extends GalaxyDialog
   {
      
      public static const NAME:String = "GalaxyNotEnoughPremiumDialog";
      
      public function GalaxyNotEnoughPremiumDialog(param1:Sprite)
      {
         super(param1);
      }
      
      override protected function applyProperties() : void
      {
         textFieldManager.saveAndSetText(this.dialog.txt_title,Constants_XML_Ids.WARNING_TITLE_NOT_ENOUGH_PREMIUM);
         textFieldManager.saveAndSetText(this.dialog.txt_copy,Constants_XML_Ids.WARNING_COPY_NOT_ENOUGH_PREMIUM);
         this.dialog.btn_toShop.toolTipText = Constants_XML_Ids.TERMS_TT_PREMIUM_CURRENCY_ADD;
         this.dialog.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         switch(param1.target)
         {
            case this.dialog.btn_toShop:
               hide();
               if(this.dialogProperties.functionYes != null)
               {
                  this.dialogProperties.functionYes(null);
               }
               break;
            case this.dialog.btn_close:
               hide();
               if(this.dialogProperties.functionNo != null)
               {
                  this.dialogProperties.functionNo(null);
               }
         }
      }
      
      protected function get dialogProperties() : GalaxyStandardYesNoDialogProperties
      {
         return properties as GalaxyStandardYesNoDialogProperties;
      }
      
      protected function get dialog() : GalaxyNotEnoughPremium
      {
         return disp as GalaxyNotEnoughPremium;
      }
   }
}

