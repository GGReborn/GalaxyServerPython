package com.goodgamestudios.galaxy.view.dialogs.standard
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.basic.view.CommonDialogNames;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyDialog;
   import com.goodgamestudios.galaxy.view.dialogs.standard.properties.GalaxyStandardYesNoDialogProperties;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class GalaxyStandardYesNoDialog extends GalaxyDialog
   {
      
      public static const NAME:String = CommonDialogNames.StandardYesNoDialog_NAME;
      
      public function GalaxyStandardYesNoDialog(param1:Sprite)
      {
         super(param1);
      }
      
      override protected function applyProperties() : void
      {
         textFieldManager.saveAndSetText(this.standardDialog.txt_title,this.standardDialogProperties.title);
         textFieldManager.saveAndSetText(this.standardDialog.txt_copy,this.standardDialogProperties.copy);
         this.standardDialog.btn_yes.toolTipText = this.standardDialogProperties.buttonLabel_yes;
         this.standardDialog.btn_no.toolTipText = this.standardDialogProperties.buttonLabel_no;
         this.standardDialog.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
      }
      
      override public function show() : void
      {
         super.show();
         textFieldManager.saveAndSetText(this.standardDialog.btn_yes.textField,this.standardDialogProperties.buttonLabel_yes);
         textFieldManager.saveAndSetText(this.standardDialog.btn_no.textField,this.standardDialogProperties.buttonLabel_no);
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         switch(param1.target)
         {
            case this.standardDialog.btn_yes:
               hide();
               if(this.standardDialogProperties.functionYes != null)
               {
                  this.standardDialogProperties.functionYes(null);
               }
               break;
            case this.standardDialog.btn_close:
               hide();
               if(this.standardDialogProperties.functionClose != null)
               {
                  this.standardDialogProperties.functionClose(null);
                  break;
               }
               if(this.standardDialogProperties.functionNo != null)
               {
                  this.standardDialogProperties.functionNo(null);
               }
               break;
            case this.standardDialog.btn_no:
               hide();
               if(this.standardDialogProperties.functionNo != null)
               {
                  this.standardDialogProperties.functionNo(null);
               }
         }
      }
      
      protected function get standardDialogProperties() : GalaxyStandardYesNoDialogProperties
      {
         return properties as GalaxyStandardYesNoDialogProperties;
      }
      
      protected function get standardDialog() : GalaxyStandardYesNo
      {
         return disp as GalaxyStandardYesNo;
      }
   }
}

