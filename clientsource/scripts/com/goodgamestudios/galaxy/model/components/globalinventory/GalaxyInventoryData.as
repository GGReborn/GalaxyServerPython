package com.goodgamestudios.galaxy.model.components.globalinventory
{
   import com.goodgamestudios.galaxy.constants.Constants_Inventory;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.factories.InventoryElementCreator;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyBasicData;
   import com.goodgamestudios.galaxy.model.components.globalinventory.elements.EmptySlotElement;
   import com.goodgamestudios.galaxy.model.components.globalinventory.elements.IInventoryElement;
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   import com.goodgamestudios.galaxy.view.dialogs.standard.GalaxyStandardOkDialog;
   import com.goodgamestudios.galaxy.view.dialogs.standard.properties.GalaxyStandardOkDialogProperties;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.InventoryComponent;
   import com.goodgamestudios.signal.IntSignal;
   import com.goodgamestudios.signal.NoneValueSignal;
   import com.goodgamestudios.signal.ObjectSignal;
   
   public class GalaxyInventoryData extends GalaxyBasicData
   {
      
      public var slotListChanged:NoneValueSignal = new NoneValueSignal();
      
      public var slotPriceChanged:IntSignal = new IntSignal();
      
      public var slotBuyNotEnoughPremiumSignal:NoneValueSignal = new NoneValueSignal();
      
      public var dragIsoInventoryObject:ObjectSignal = new ObjectSignal();
      
      private var _slotList:Vector.<IInventoryElement>;
      
      private var _activatedSlotNum:int;
      
      private var inventoryCreator:InventoryElementCreator;
      
      private var _itemArrayLength:int;
      
      public function GalaxyInventoryData()
      {
         super();
         this.inventoryCreator = new InventoryElementCreator();
         this.destroy();
      }
      
      public function parseGIG(param1:Object) : void
      {
         var _loc2_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:Array = null;
         var _loc8_:IInventoryElement = null;
         _loc2_ = 0;
         while(_loc2_ < this._slotList.length)
         {
            this._slotList[0].destroy();
            this._slotList.splice(0,1);
            _loc2_--;
            _loc2_++;
         }
         this._activatedSlotNum = parseInt(param1.AS);
         var _loc3_:Array = param1.IL as Array;
         this._itemArrayLength = _loc3_.length;
         var _loc4_:int = this.calcTotalSlots(this._activatedSlotNum,this._itemArrayLength);
         _loc2_ = 0;
         while(_loc2_ < _loc4_)
         {
            _loc5_ = -1;
            if(_loc2_ < this._itemArrayLength)
            {
               _loc7_ = _loc3_[_loc2_] as Array;
               _loc5_ = int(_loc7_[0]);
               _loc6_ = int(_loc7_[1]);
            }
            _loc8_ = this.inventoryCreator.createElement(_loc5_);
            _loc8_.index = _loc2_;
            _loc8_.amount = _loc6_;
            this.addSlotIndexToInventoryComponent(_loc8_.element,_loc2_);
            this.addLockedStatus(_loc2_,_loc8_);
            this._slotList.push(_loc8_);
            _loc2_++;
         }
         this.slotListChanged.signal();
         this.slotPriceChanged.signal(this._activatedSlotNum);
      }
      
      public function checkFullInventory() : void
      {
         if(this.firstLockedElementIndex < this.numOfItems)
         {
            GalaxyLayoutManager.getInstance().showDialog(GalaxyStandardOkDialog.NAME,new GalaxyStandardOkDialogProperties(Constants_XML_Ids.ALERT_TITLE_INVENTORY_SLOTS_FULL,Constants_XML_Ids.ALERT_COPY_INVENTORY_SLOTS_FULL));
         }
      }
      
      private function addSlotIndexToInventoryComponent(param1:GalaxyWorldObjectVO, param2:int) : void
      {
         if(!param1)
         {
            return;
         }
         var _loc3_:InventoryComponent = param1.getComponent(InventoryComponent.TYPE) as InventoryComponent;
         if(!_loc3_)
         {
            return;
         }
         _loc3_.slotIndex = param2;
      }
      
      private function addLockedStatus(param1:int, param2:IInventoryElement) : void
      {
         if(param1 < this._activatedSlotNum)
         {
            param2.locked = false;
         }
         else if(param1 == this._activatedSlotNum)
         {
            param2.locked = true;
            param2.firstLockedElement = true;
         }
         else
         {
            param2.locked = true;
         }
      }
      
      public function parseGIB(param1:Object) : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:IInventoryElement = null;
         this._slotList[this._activatedSlotNum].locked = false;
         this._activatedSlotNum = parseInt(param1.AS);
         this._slotList[this._activatedSlotNum].firstLockedElement = true;
         var _loc2_:int = int(this._slotList.length);
         var _loc3_:int = this.calcTotalSlots(this._activatedSlotNum,0);
         if(_loc2_ < _loc3_)
         {
            _loc4_ = _loc3_ - _loc2_;
            _loc5_ = 0;
            while(_loc5_ < _loc4_)
            {
               _loc6_ = this.inventoryCreator.createElement(-1);
               _loc6_.index = _loc2_ + _loc5_;
               this.addLockedStatus(_loc2_ + _loc5_,_loc6_);
               this._slotList.push(_loc6_);
               _loc5_++;
            }
         }
         this.slotListChanged.signal();
         this.slotPriceChanged.signal(this._activatedSlotNum);
      }
      
      private function calcTotalSlots(param1:int, param2:int) : int
      {
         var _loc4_:int = 0;
         var _loc3_:int = Math.max(param1 - 2,param2);
         if(_loc3_ % Constants_Inventory.SLOTS_PER_ROW > 0)
         {
            _loc4_ = _loc3_ + Constants_Inventory.SLOTS_PER_ROW - _loc3_ % Constants_Inventory.SLOTS_PER_ROW + Constants_Inventory.SLOTS_PER_ROW;
         }
         else
         {
            _loc4_ = _loc3_ + Constants_Inventory.SLOTS_PER_ROW;
         }
         return _loc4_;
      }
      
      public function getInventoryAmountByWodId(param1:int) : int
      {
         var _loc3_:IInventoryElement = null;
         var _loc4_:InventoryComponent = null;
         var _loc2_:int = 0;
         for each(_loc3_ in this._slotList)
         {
            if(!(_loc3_ is EmptySlotElement) && _loc3_.element.wodId == param1)
            {
               _loc4_ = _loc3_.element.getComponent(InventoryComponent.TYPE) as InventoryComponent;
               if(_loc4_)
               {
                  _loc2_ += _loc4_.amount;
               }
            }
         }
         return _loc2_;
      }
      
      public function get slotList() : Vector.<IInventoryElement>
      {
         return this._slotList;
      }
      
      public function getSlotIndexByElementVO(param1:GalaxyWorldObjectVO) : int
      {
         var _loc2_:IInventoryElement = null;
         for each(_loc2_ in this._slotList)
         {
            if(_loc2_.element == param1)
            {
               return _loc2_.index;
            }
         }
         return -1;
      }
      
      override public function destroy() : void
      {
         this._slotList = new Vector.<IInventoryElement>();
         this._itemArrayLength = 0;
         this._activatedSlotNum = 0;
         super.destroy();
      }
      
      public function get firstLockedElementIndex() : int
      {
         return this._activatedSlotNum;
      }
      
      public function get numOfItems() : int
      {
         return this._itemArrayLength;
      }
      
      public function get activatedSlotNum() : int
      {
         return this._activatedSlotNum;
      }
   }
}

