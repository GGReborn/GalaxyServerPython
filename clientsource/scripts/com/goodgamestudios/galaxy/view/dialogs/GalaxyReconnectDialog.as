package com.goodgamestudios.galaxy.view.dialogs
{
   import com.goodgamestudios.basic.view.CommonDialogNames;
   import com.goodgamestudios.basic.view.dialogs.BasicReconnectDialogProperties;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class GalaxyReconnectDialog extends GalaxyDialog
   {
      
      public static const NAME:String = CommonDialogNames.ReconnectDialog_NAME;
      
      public function GalaxyReconnectDialog(param1:Sprite)
      {
         super(param1);
      }
      
      override public function show() : void
      {
         super.show();
         textFieldManager.saveAndSetText(this.dialog.btn_ok.textField,this.dialogProperties.buttonLabel_reconnect);
         this.dialog.btn_close.visible = false;
      }
      
      override protected function applyProperties() : void
      {
         textFieldManager.saveAndSetText(this.dialog.txt_title,this.dialogProperties.title);
         textFieldManager.saveAndSetText(this.dialog.txt_copy,this.dialogProperties.copy);
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         switch(param1.target)
         {
            case this.dialog.btn_ok:
               hide();
               if(this.dialogProperties.functionReconnect != null)
               {
                  this.dialogProperties.functionReconnect();
               }
         }
      }
      
      protected function get dialogProperties() : BasicReconnectDialogProperties
      {
         return properties as BasicReconnectDialogProperties;
      }
      
      protected function get dialog() : GalaxyStandardOk
      {
         return disp as GalaxyStandardOk;
      }
   }
}

