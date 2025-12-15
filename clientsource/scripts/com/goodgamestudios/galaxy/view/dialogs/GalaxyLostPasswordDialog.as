package com.goodgamestudios.galaxy.view.dialogs
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.basic.controller.clientCommands.BasicLostPasswordCommand;
   import com.goodgamestudios.galaxy.view.components.GalaxyFullScreenInputBlocker;
   import com.goodgamestudios.galaxy.view.dialogs.properties.GalaxyLostPasswordDialogProperties;
   import com.goodgamestudios.galaxy.view.dialogs.standard.GalaxyStandardOkDialog;
   import com.goodgamestudios.galaxy.view.dialogs.standard.properties.GalaxyStandardOkDialogProperties;
   import com.goodgamestudios.stringhelper.TextValide;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class GalaxyLostPasswordDialog extends GalaxyDialog
   {
      
      public static const NAME:String = "GalaxyLostPasswordDialog";
      
      public function GalaxyLostPasswordDialog(param1:Sprite)
      {
         super(param1);
      }
      
      override protected function applyProperties() : void
      {
         this.dialog.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
         textFieldManager.saveAndSetText(this.dialog.txt_title,this.dialogProperties.title);
         textFieldManager.saveAndSetText(this.dialog.txt_copy,this.dialogProperties.copy);
         textFieldManager.setText(this.dialog.input_email,"");
         layoutManager.viewComponentObserverManager.subscripe(new GalaxyFullScreenInputBlocker(this.dialog.input_email));
      }
      
      override public function show() : void
      {
         super.show();
         textFieldManager.saveAndSetText(this.dialog.btn_ok.textField,this.dialogProperties.buttonLabel_yes);
         this.dialog.btn_ok.toolTipText = this.dialogProperties.buttonLabel_yes;
         textFieldManager.saveAndSetText(this.dialog.btn_cancle.textField,this.dialogProperties.buttonLabel_no);
         this.dialog.btn_cancle.toolTipText = this.dialogProperties.buttonLabel_no;
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         switch(param1.target)
         {
            case this.dialog.btn_ok:
               if(!TextValide.isEmailString(this.dialog.input_email.text))
               {
                  layoutManager.showDialog(GalaxyStandardOkDialog.NAME,new GalaxyStandardOkDialogProperties(GenericTextIds.ALERT_WARNING,GenericTextIds.REGISTER_EMAILWRONG_COPY));
                  break;
               }
               if(this.dialog.input_email.text.length > 0 && TextValide.isSmartFoxValide(this.dialog.input_email.text))
               {
                  this.sendLostPassword();
                  hide();
                  break;
               }
               layoutManager.showDialog(GalaxyStandardOkDialog.NAME,new GalaxyStandardOkDialogProperties(GenericTextIds.ALERT_WARNING,GenericTextIds.REGISTER_EMAIL_COPY));
               break;
            case this.dialog.btn_cancle:
            case this.dialog.btn_close:
               hide();
               if(this.dialogProperties.functionNo != null)
               {
                  this.dialogProperties.functionNo(null);
               }
         }
      }
      
      private function sendLostPassword() : void
      {
         BasicLostPasswordCommand.sendMessage(this.dialog.input_email.text);
      }
      
      protected function get dialogProperties() : GalaxyLostPasswordDialogProperties
      {
         return properties as GalaxyLostPasswordDialogProperties;
      }
      
      protected function get dialog() : GalaxyLostPassword
      {
         return disp as GalaxyLostPassword;
      }
   }
}

