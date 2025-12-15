package com.goodgamestudios.galaxy.view.dialogs.standard
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.basic.view.CommonDialogNames;
   import com.goodgamestudios.basic.view.dialogs.BasicStandardOkDialogProperties;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyDialog;
   import com.goodgamestudios.galaxy.view.dialogs.standard.properties.GalaxyStandardOkDialogProperties;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class GalaxyStandardOkDialog extends GalaxyDialog
   {
      
      public static const NAME:String = CommonDialogNames.StandardOkDialog_NAME;
      
      public function GalaxyStandardOkDialog(param1:Sprite)
      {
         super(param1);
      }
      
      override protected function applyProperties() : void
      {
         textFieldManager.saveAndSetText(this.standardDialog.txt_title,this.standardProperties.title);
         this.standardDialog.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
         if(Boolean(this.dialogProperties) && Boolean(this.dialogProperties.textParam))
         {
            textFieldManager.saveAndSetText(this.standardDialog.txt_copy,this.standardProperties.copy,this.dialogProperties.textParam);
         }
         else
         {
            textFieldManager.saveAndSetText(this.standardDialog.txt_copy,this.standardProperties.copy);
         }
      }
      
      override public function show() : void
      {
         super.show();
         textFieldManager.saveAndSetText(this.standardDialog.btn_ok.textField,this.standardProperties.buttonLabel_ok);
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         switch(param1.target)
         {
            case this.standardDialog.btn_close:
            case this.standardDialog.btn_ok:
               this.onClose();
         }
      }
      
      private function onClose() : void
      {
         hide();
         if(this.standardProperties.functionOk != null)
         {
            this.standardProperties.functionOk(null);
         }
      }
      
      protected function get standardProperties() : BasicStandardOkDialogProperties
      {
         return properties as BasicStandardOkDialogProperties;
      }
      
      protected function get dialogProperties() : GalaxyStandardOkDialogProperties
      {
         return properties as GalaxyStandardOkDialogProperties;
      }
      
      protected function get standardDialog() : GalaxyStandardOk
      {
         return disp as GalaxyStandardOk;
      }
   }
}

