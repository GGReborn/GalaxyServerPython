package com.goodgamestudios.galaxy.view.panels.globalinventory
{
   import com.goodgamestudios.galaxy.constants.Constants_Inventory;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.globalinventory.elements.GlobalInventoryContentVO;
   import com.goodgamestudios.galaxy.model.components.globalinventory.elements.IInventoryElement;
   import com.goodgamestudios.galaxy.view.components.GalaxyFlashUIComponent;
   import com.goodgamestudios.galaxy.view.scrollList.IItemRender;
   import flash.display.DisplayObject;
   
   public class GalaxyGlobalInventoryList extends GalaxyFlashUIComponent
   {
      
      private var itemRenders:Vector.<IItemRender>;
      
      public function GalaxyGlobalInventoryList(param1:DisplayObject)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         this.itemRenders = new Vector.<IItemRender>();
      }
      
      public function updateList() : void
      {
         var _loc1_:IInventoryElement = null;
         var _loc2_:int = 0;
         var _loc3_:IItemRender = null;
         var _loc5_:GlobalInventoryContentVO = null;
         var _loc4_:Vector.<IItemRender> = new Vector.<IItemRender>();
         _loc2_ = 0;
         while(_loc2_ < GalaxyModel.globalInventory.slotList.length)
         {
            _loc1_ = GalaxyModel.globalInventory.slotList[_loc2_];
            _loc3_ = _loc1_.itemRender;
            _loc3_.addDisp(_loc1_.createDisp(),this.itemHolder);
            _loc5_ = new GlobalInventoryContentVO();
            _loc5_.inventoryElement = _loc1_;
            _loc3_.content = _loc5_;
            _loc3_.x = _loc2_ % Constants_Inventory.SLOTS_PER_ROW * (Constants_Inventory.SLOT_ITEM_WIDTH + Constants_Inventory.SLOT_ITEM_OFFSETX);
            _loc3_.y = Math.floor(_loc2_ / Constants_Inventory.SLOTS_PER_ROW) * (Constants_Inventory.SLOT_ITEM_HEIGHT + Constants_Inventory.SLOT_ITEM_OFFSETY);
            _loc4_.push(_loc3_);
            _loc2_++;
         }
         this.destroyItemsFromList();
         this.itemRenders = _loc4_;
      }
      
      private function get itemHolder() : emptyMC
      {
         return disp as emptyMC;
      }
      
      override public function destroy() : void
      {
         this.destroyItemsFromList();
         super.destroy();
      }
      
      private function destroyItemsFromList() : void
      {
         while(this.itemRenders.length > 0)
         {
            this.itemRenders[0].destroy();
            this.itemRenders.splice(0,1);
         }
      }
   }
}

