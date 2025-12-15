package com.goodgamestudios.galaxy.view.dialogs.standard
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.basic.view.dialogs.BasicStandardOkDialogProperties;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyDialog;
   import com.goodgamestudios.galaxy.view.dialogs.standard.properties.GalaxyStandardOkTwoCopiesDialogProperties;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class GalaxyStandardOkTwoCopiesDialog extends GalaxyDialog
   {
      
      public static const NAME:String = "GalaxyStandardOkTwoCopiesDialog";
      
      public function GalaxyStandardOkTwoCopiesDialog(param1:Sprite)
      {
         super(param1);
      }
      
      override protected function applyProperties() : void
      {
         textFieldManager.saveAndSetText(this.standardDialog.txt_title,this.standardProperties.title);
         this.standardDialog.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
         if(Boolean(this.dialogProperties) && Boolean(this.dialogProperties.textParam))
         {
            textFieldManager.saveAndSetText(this.standardDialog.txt_copy1,this.standardProperties.copy,this.dialogProperties.textParam);
         }
         else
         {
            textFieldManager.saveAndSetText(this.standardDialog.txt_copy1,this.standardProperties.copy);
         }
         if(Boolean(this.dialogProperties) && Boolean(this.dialogProperties.textParam2))
         {
            textFieldManager.saveAndSetText(this.standardDialog.txt_copy2,this.dialogProperties.copy2,this.dialogProperties.textParam2);
         }
         else
         {
            textFieldManager.saveAndSetText(this.standardDialog.txt_copy2,this.dialogProperties.copy2);
         }
      }
      
      override public function show() : void
      {
         super.show();
         textFieldManager.saveAndSetText(this.standardDialog.btn_ok.textField,this.dialogProperties.buttonLabel_ok);
         this.standardDialog.btn_ok.toolTipText = this.dialogProperties.btnToolTipText;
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
      
      protected function get dialogProperties() : GalaxyStandardOkTwoCopiesDialogProperties
      {
         return properties as GalaxyStandardOkTwoCopiesDialogProperties;
      }
      
      protected function get standardDialog() : GalaxyStandardOkTwoCopies
      {
         return disp as GalaxyStandardOkTwoCopies;
      }
   }
}

