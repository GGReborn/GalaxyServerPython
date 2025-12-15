package com.goodgamestudios.galaxy.view.dialogs.globalinventory
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.controller.commandVO.globalinventory.C2SGlobalInventoryDeleteItem;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyDialog;
   import com.goodgamestudios.galaxy.view.dialogs.properties.GalaxyGlobalInventoryDeleteDialogProperties;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class GalaxyGlobalInventoryDeleteDialog extends GalaxyDialog
   {
      
      public static const NAME:String = "GalaxyGlobalInventoryDeleteDialog";
      
      public function GalaxyGlobalInventoryDeleteDialog(param1:Sprite)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         textFieldManager.saveAndSetText(this.dialog.txt_title,Constants_XML_Ids.WARNING_TITLE_DELETE_INVENTORY_ITEM);
         textFieldManager.saveAndSetText(this.dialog.txt_copy,Constants_XML_Ids.WARNING_COPY_DELETE_INVENTORY_ITEM);
         this.dialog.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
      }
      
      override public function show() : void
      {
         super.show();
         textFieldManager.saveAndSetText(this.dialog.btn_delete.textField,Constants_XML_Ids.BUTTON_DELETE);
         this.dialog.btn_delete.toolTipText = Constants_XML_Ids.WARNING_TT_DELETE_INVENTORY_ITEM;
         textFieldManager.saveAndSetText(this.dialog.btn_cancel.textField,GenericTextIds.BUTTON_CANCEL);
         this.dialog.btn_cancel.toolTipText = GenericTextIds.BUTTON_CANCEL;
         this.dialog.itemHolder.clear();
         this.dialog.itemHolder.addChild(this.dialogProperties.itemAsset);
         textFieldManager.saveAndSetText(this.dialog.txt_copy2,this.dialogProperties.itemName);
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         var _loc2_:Object = null;
         super.onClick(param1);
         switch(param1.target)
         {
            case this.dialog.btn_delete:
               _loc2_ = {"SI":this.dialogProperties.index};
               GalaxyModel.smartfoxClient.sendCommandVO(new C2SGlobalInventoryDeleteItem(_loc2_));
               hide();
               break;
            case this.dialog.btn_close:
            case this.dialog.btn_cancel:
               hide();
         }
      }
      
      private function get dialogProperties() : GalaxyGlobalInventoryDeleteDialogProperties
      {
         return properties as GalaxyGlobalInventoryDeleteDialogProperties;
      }
      
      protected function get dialog() : GlobalInventoryDeleteDialog
      {
         return disp as GlobalInventoryDeleteDialog;
      }
   }
}

