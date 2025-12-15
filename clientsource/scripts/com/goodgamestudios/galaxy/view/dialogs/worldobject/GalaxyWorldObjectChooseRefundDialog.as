package com.goodgamestudios.galaxy.view.dialogs.worldobject
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.SharedBalancing;
   import com.goodgamestudios.galaxy.view.components.amount.GalaxyWOSelectAmountComponent;
   import com.goodgamestudios.galaxy.view.components.wovalue.GalaxyWOValueRefundComponent;
   import com.goodgamestudios.galaxy.world.vo.component.BaseDefinitionComponent;
   import com.goodgamestudios.galaxy.world.vo.component.InventoryComponent;
   import com.goodgamestudios.galaxy.world.vo.component.ShopComponent;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class GalaxyWorldObjectChooseRefundDialog extends GalaxyWorldObjectDialog
   {
      
      public static const NAME:String = "GalaxyWorldObjectChooseRefundDialog";
      
      private var selectAmountComponent:GalaxyWOSelectAmountComponent;
      
      private var refundComponent:GalaxyWOValueRefundComponent;
      
      private var amount:int;
      
      public function GalaxyWorldObjectChooseRefundDialog(param1:Sprite)
      {
         super(param1);
         this.selectAmountComponent = new GalaxyWOSelectAmountComponent(this.dialog.amountComponent);
         this.refundComponent = new GalaxyWOValueRefundComponent(this.dialog.refundComponent);
      }
      
      override protected function applyProperties() : void
      {
         var _loc1_:int = 1;
         var _loc2_:InventoryComponent = dialogProperties.vo.getComponent(InventoryComponent.TYPE) as InventoryComponent;
         this.selectAmountComponent.setValues(_loc1_,_loc2_.amount);
         this.onAmountChange(_loc1_);
         textFieldManager.saveAndSetText(this.dialog.txt_title,Constants_XML_Ids.WARNING_TITLE_DELETE_INVENTORY_ITEMS);
         var _loc3_:ShopComponent = dialogProperties.vo.getComponent(ShopComponent.TYPE) as ShopComponent;
         textFieldManager.saveAndSetText(this.dialog.txt_copy,Constants_XML_Ids.WARNING_COPY_DELETE_INVENTORY_ITEM);
         var _loc4_:BaseDefinitionComponent = dialogProperties.vo.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
         textFieldManager.saveAndSetText(this.dialog.txt_amount,_loc4_.baseID + Constants_XML_Ids.BUILDING_NAME);
      }
      
      override public function show() : void
      {
         super.show();
         textFieldManager.saveAndSetText(this.dialog.btn_yes.textField,GenericTextIds.BUTTON_OKAY);
         textFieldManager.saveAndSetText(this.dialog.btn_no.textField,GenericTextIds.BUTTON_CANCEL);
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         this.selectAmountComponent.show();
         this.selectAmountComponent.changeAmountSignal.add(this.onAmountChange);
      }
      
      override public function removeEventsOnHide() : void
      {
         super.removeEventsOnHide();
         this.selectAmountComponent.hide();
         this.selectAmountComponent.changeAmountSignal.remove(this.onAmountChange);
      }
      
      private function onAmountChange(param1:int) : void
      {
         this.amount = param1;
         this.refundComponent.addValues(dialogProperties.vo,this.amount,SharedBalancing.DISASSEMBLE_BUILDING_RESOURCE_PERCENT);
      }
      
      override protected function addPic() : void
      {
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         var _loc2_:Object = null;
         super.onClick(param1);
         switch(param1.target)
         {
            case this.dialog.btn_yes:
               _loc2_ = {
                  "WID":dialogProperties.vo.wodId,
                  "A":this.amount
               };
               if(dialogProperties.functionOne != null)
               {
                  dialogProperties.functionOne(_loc2_);
               }
               hide();
               break;
            case this.dialog.btn_close:
            case this.dialog.btn_no:
               hide();
         }
      }
      
      protected function get dialog() : GalaxyWorldObjectChooseRefund
      {
         return disp as GalaxyWorldObjectChooseRefund;
      }
   }
}

