package com.goodgamestudios.galaxy.view.components.buildlist
{
   import com.goodgamestudios.galaxy.model.components.buildlist.IBuildList;
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   import com.goodgamestudios.signal.NoneValueSignal;
   import com.gskinner.motion.GTweener;
   import com.gskinner.motion.easing.Sine;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   public class BasicBuildListComponent
   {
      
      public static const ALIGN_HORIZONTAL:int = 0;
      
      public static const ALIGN_VERTICAL:int = 1;
      
      private var _alignment:int;
      
      private var _componentMC:MovieClip;
      
      private var _itemMC:MovieClip;
      
      protected var _buildlist:IBuildList;
      
      private var _items:Array;
      
      private var _selectedDragItem:BasicBuildListItem;
      
      private var _selectedSlot:int = -1;
      
      public var selectItemSignal:NoneValueSignal = new NoneValueSignal();
      
      public function BasicBuildListComponent(param1:MovieClip, param2:int)
      {
         super();
         this._componentMC = param1;
         this._itemMC = this._componentMC.mc_items;
         this._alignment = param2;
      }
      
      public function get selectedSlot() : int
      {
         return this._selectedSlot;
      }
      
      public function set selectedSlot(param1:int) : void
      {
         if(this.selectedItem)
         {
            this.selectedItem.isSelected = false;
         }
         this._selectedSlot = param1;
         if(this._selectedSlot >= 0 && this._selectedSlot < this._items.length)
         {
            (this._items[this._selectedSlot] as BasicBuildListItem).isSelected = true;
         }
         this.selectItemSignal.signal();
      }
      
      public function get selectedItem() : BasicBuildListItem
      {
         if(this._selectedSlot >= 0 && this._selectedSlot < this._items.length)
         {
            return this._items[this._selectedSlot] as BasicBuildListItem;
         }
         return null;
      }
      
      public function get firstSlotItem() : BasicBuildListItem
      {
         if(Boolean(this._items[0]) && this._items[0].unitPackageSlotVO.remainingTimeInSeconds > 0)
         {
            return this._items[0] as BasicBuildListItem;
         }
         return null;
      }
      
      public function fillItems(param1:IBuildList) : void
      {
         var _loc3_:BasicBuildListItem = null;
         this.clearItems();
         if(this._buildlist != param1)
         {
            this.selectedSlot = -1;
         }
         this._buildlist = param1;
         var _loc2_:int = 0;
         while(_loc2_ < param1.numOfSlots)
         {
            _loc3_ = this.createBuildListItem();
            _loc3_.slotVO = param1.getSlotByArrayPos(_loc2_);
            _loc3_.pos = _loc2_;
            if(_loc3_.pos == this._selectedSlot)
            {
               if(!_loc3_.isFree && !_loc3_.isLocked)
               {
                  _loc3_.isSelected = true;
               }
               else
               {
                  this._selectedSlot = -1;
               }
            }
            this.initBuildListItem(_loc3_);
            this._itemMC.addChild(_loc3_.disp);
            this._itemMC.setChildIndex(_loc3_.disp,0);
            this._items.push(_loc3_);
            _loc2_++;
         }
      }
      
      protected function createBuildListItem() : BasicBuildListItem
      {
         return null;
      }
      
      protected function initBuildListItem(param1:BasicBuildListItem) : void
      {
         param1.disp.addEventListener(MouseEvent.ROLL_OVER,this.onMouseOverItem);
         if(!param1.slotVO.isFree && !param1.slotVO.isLocked)
         {
            param1.disp.content.addEventListener(MouseEvent.MOUSE_DOWN,this.onItemMouseDown);
         }
         switch(this._alignment)
         {
            case ALIGN_HORIZONTAL:
               param1.disp.x = param1.pos * param1.ITEM_SLOTSIZE;
               break;
            case ALIGN_VERTICAL:
               param1.disp.y = param1.pos * param1.ITEM_SLOTSIZE;
         }
         param1.setIcons();
      }
      
      protected function showBuySlotDialog() : void
      {
      }
      
      protected function onItemMouseUp(param1:MouseEvent) : void
      {
         if(!this._selectedDragItem)
         {
            return;
         }
         this._selectedDragItem.disp.content.removeEventListener(MouseEvent.MOUSE_UP,this.onItemMouseUp);
         this._componentMC.removeEventListener(MouseEvent.MOUSE_MOVE,this.onItemMouseMove);
         this._selectedDragItem.disp.removeEventListener(MouseEvent.ROLL_OUT,this.onItemMouseUp);
         GTweener.removeTweens(this._selectedDragItem.disp);
         GTweener.to(this._selectedDragItem.disp,0.1,{
            "alpha":1,
            "scaleX":1,
            "scaleY":1
         });
         switch(this._alignment)
         {
            case ALIGN_HORIZONTAL:
               this._selectedDragItem.disp.x = Math.round(this._selectedDragItem.disp.x / this._selectedDragItem.ITEM_SLOTSIZE) * this._selectedDragItem.ITEM_SLOTSIZE;
               break;
            case ALIGN_VERTICAL:
               this._selectedDragItem.disp.y = Math.round(this._selectedDragItem.disp.y / this._selectedDragItem.ITEM_SLOTSIZE) * this._selectedDragItem.ITEM_SLOTSIZE;
         }
         if(this._selectedDragItem.pos != this._selectedDragItem.oldPos)
         {
            this.requestMoveFromServer(this._selectedDragItem);
         }
         this._selectedDragItem = null;
      }
      
      protected function requestMoveFromServer(param1:BasicBuildListItem) : void
      {
      }
      
      protected function onItemMouseDown(param1:MouseEvent) : void
      {
         var _loc2_:MovieClip = param1.target as MovieClip;
         var _loc3_:BasicBuildListItem = (_loc2_.parent as Object).bItem as BasicBuildListItem;
         this._itemMC.setChildIndex(_loc3_.disp,this._buildlist.numOfSlots - 1);
         GTweener.removeTweens(_loc3_.disp);
         GTweener.to(_loc3_.disp,0.1,{
            "scaleX":1.1,
            "scaleY":1.1,
            "alpha":0.6
         });
         this._selectedDragItem = _loc3_;
         this._selectedDragItem.oldPos = this._selectedDragItem.pos;
         this._selectedDragItem.disp.content.addEventListener(MouseEvent.MOUSE_UP,this.onItemMouseUp);
         this._componentMC.addEventListener(MouseEvent.MOUSE_MOVE,this.onItemMouseMove);
         this._selectedDragItem.disp.addEventListener(MouseEvent.ROLL_OUT,this.onItemMouseUp);
      }
      
      protected function onMouseOverItem(param1:MouseEvent) : void
      {
         var _loc2_:BasicBuildListItem = param1.target.bItem;
         if(_loc2_.isLocked)
         {
            _loc2_.disp.useHandCursor = _loc2_.disp.buttonMode = true;
         }
         else if(_loc2_.isFree)
         {
            _loc2_.disp.useHandCursor = _loc2_.disp.buttonMode = false;
         }
         else
         {
            _loc2_.disp.useHandCursor = _loc2_.disp.buttonMode = true;
         }
      }
      
      private function onItemMouseMove(param1:MouseEvent) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:int = (this._buildlist.slotsInUse - 1) * this._selectedDragItem.ITEM_SLOTSIZE;
         switch(this._alignment)
         {
            case ALIGN_HORIZONTAL:
               _loc3_ = this._componentMC.mouseX - (this._selectedDragItem.ITEM_SLOTSIZE + this._selectedDragItem.ITEM_SPACE) / 2;
               this._selectedDragItem.disp.x = Math.max(Math.min(_loc3_,_loc2_),0);
               _loc4_ = Math.round(this._selectedDragItem.disp.x / this._selectedDragItem.ITEM_SLOTSIZE);
               break;
            case ALIGN_VERTICAL:
               _loc3_ = this._componentMC.mouseY - (this._selectedDragItem.ITEM_SLOTSIZE + this._selectedDragItem.ITEM_SPACE) / 2;
               this._selectedDragItem.disp.y = Math.max(Math.min(_loc3_,_loc2_),0);
               _loc4_ = Math.round(this._selectedDragItem.disp.y / this._selectedDragItem.ITEM_SLOTSIZE);
         }
         if(this._selectedDragItem.pos != _loc4_)
         {
            this.switchItemPos(this._selectedDragItem,_loc4_);
         }
      }
      
      private function switchItemPos(param1:BasicBuildListItem, param2:int) : void
      {
         var _loc4_:MovieClip = null;
         var _loc5_:BasicBuildListItem = null;
         var _loc3_:int = 0;
         while(_loc3_ < this._itemMC.numChildren)
         {
            _loc4_ = this._itemMC.getChildAt(_loc3_) as MovieClip;
            _loc5_ = _loc4_.bItem as BasicBuildListItem;
            if(_loc5_.pos == param2)
            {
               _loc5_.pos = param1.pos;
               break;
            }
            _loc3_++;
         }
         GTweener.removeTweens(_loc5_.disp);
         switch(this._alignment)
         {
            case ALIGN_HORIZONTAL:
               GTweener.to(_loc5_.disp,0.25,{"x":_loc5_.pos * _loc5_.ITEM_SLOTSIZE},{"ease":Sine.easeInOut});
               break;
            case ALIGN_VERTICAL:
               GTweener.to(_loc5_.disp,0.25,{"y":_loc5_.pos * _loc5_.ITEM_SLOTSIZE},{"ease":Sine.easeInOut});
         }
         this._buildlist.switchSlots(param1.pos,param2);
         param1.pos = param2;
         _loc5_.setIcons();
         param1.setIcons();
      }
      
      public function clearItems() : void
      {
         var _loc1_:BasicBuildListItem = null;
         this._selectedDragItem = null;
         this._componentMC.removeEventListener(MouseEvent.MOUSE_MOVE,this.onItemMouseMove);
         for each(_loc1_ in this._items)
         {
            _loc1_.disp.content.removeEventListener(MouseEvent.MOUSE_UP,this.onItemMouseUp);
            _loc1_.disp.removeEventListener(MouseEvent.ROLL_OUT,this.onItemMouseUp);
            _loc1_.disp.removeEventListener(MouseEvent.ROLL_OVER,this.onMouseOverItem);
            _loc1_.disp.content.removeEventListener(MouseEvent.MOUSE_DOWN,this.onItemMouseDown);
            _loc1_.remove();
            this._itemMC.removeChild(_loc1_.disp);
         }
         this._items = [];
      }
      
      protected function get layoutManager() : GalaxyLayoutManager
      {
         return GalaxyLayoutManager.getInstance();
      }
   }
}

