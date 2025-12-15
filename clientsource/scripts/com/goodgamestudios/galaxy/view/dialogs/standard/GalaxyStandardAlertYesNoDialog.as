package com.goodgamestudios.galaxy.view.dialogs.standard
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyDialog;
   import com.goodgamestudios.galaxy.view.dialogs.standard.properties.GalaxyStandardAlertYesNoDialogProperties;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class GalaxyStandardAlertYesNoDialog extends GalaxyDialog
   {
      
      public static const NAME:String = "GalaxyStandardAlertYesNoDialog";
      
      public function GalaxyStandardAlertYesNoDialog(param1:Sprite)
      {
         super(param1);
      }
      
      override protected function applyProperties() : void
      {
         textFieldManager.saveAndSetText(this.alertDialog.txt_title,this.alertDialogProperties.title);
         textFieldManager.saveAndSetText(this.alertDialog.txt_copy,this.alertDialogProperties.copy);
         this.alertDialog.btn_yes.toolTipText = this.alertDialogProperties.buttonLabel_yes;
         this.alertDialog.btn_no.toolTipText = this.alertDialogProperties.buttonLabel_no;
         this.alertDialog.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
         if(this.alertDialogProperties.copy2 != null)
         {
            textFieldManager.saveAndSetText(this.alertDialog.txt_copy2,this.alertDialogProperties.copy2);
            this.alertDialog.line.visible = true;
         }
         else
         {
            textFieldManager.setText(this.alertDialog.txt_copy2,"");
            this.alertDialog.line.visible = false;
         }
      }
      
      override public function show() : void
      {
         super.show();
         textFieldManager.saveAndSetText(this.alertDialog.btn_yes.textField,this.alertDialogProperties.buttonLabel_yes);
         textFieldManager.saveAndSetText(this.alertDialog.btn_no.textField,this.alertDialogProperties.buttonLabel_no);
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         switch(param1.target)
         {
            case this.alertDialog.btn_yes:
               hide();
               if(this.alertDialogProperties.functionYes != null)
               {
                  this.alertDialogProperties.functionYes(null);
               }
               break;
            case this.alertDialog.btn_close:
               hide();
               if(this.alertDialogProperties.functionClose != null)
               {
                  this.alertDialogProperties.functionClose(null);
                  break;
               }
               if(this.alertDialogProperties.functionNo != null)
               {
                  this.alertDialogProperties.functionNo(null);
               }
               break;
            case this.alertDialog.btn_no:
               hide();
               if(this.alertDialogProperties.functionNo != null)
               {
                  this.alertDialogProperties.functionNo(null);
               }
         }
      }
      
      protected function get alertDialogProperties() : GalaxyStandardAlertYesNoDialogProperties
      {
         return properties as GalaxyStandardAlertYesNoDialogProperties;
      }
      
      protected function get alertDialog() : GalaxyStandardAlertYesNo
      {
         return disp as GalaxyStandardAlertYesNo;
      }
   }
}

