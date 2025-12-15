package com.goodgamestudios.ui.scrolllist
{
   import flash.display.MovieClip;
   import flash.events.EventDispatcher;
   import flash.events.MouseEvent;
   import flash.utils.getDefinitionByName;
   
   public class ItemList extends EventDispatcher
   {
      
      protected var _componentDisp:MovieClip;
      
      protected var _itemsVisibleAtOnce:int;
      
      protected var _itemCount:int;
      
      protected var _currentStartIndex:int;
      
      public var scrollInstanceName:String = "item";
      
      protected var _itemVEList:Vector.<ScrollItem>;
      
      protected var _itemVOList:Vector.<ScrollItemVO>;
      
      protected var _idCounter:int;
      
      public function ItemList(param1:MovieClip)
      {
         super();
         this._componentDisp = param1;
         this._idCounter = 0;
         this._componentDisp.addEventListener(MouseEvent.CLICK,this.onClick);
      }
      
      public function get componentDisp() : MovieClip
      {
         return this._componentDisp;
      }
      
      public function set scrollItemClass(param1:Class) : void
      {
         if(!this._itemVEList)
         {
            this._itemVEList = new Vector.<ScrollItem>();
         }
         var _loc2_:int = 0;
         while(this._componentDisp[this.scrollInstanceName + _loc2_])
         {
            this._itemVEList.push(new param1(this._componentDisp[this.scrollInstanceName + _loc2_]));
            _loc2_++;
         }
         this._itemsVisibleAtOnce = this._itemVEList.length;
      }
      
      public function pushContent(param1:ScrollItemVO) : void
      {
         if(!this._itemVOList)
         {
            this._itemVOList = new Vector.<ScrollItemVO>();
         }
         param1.id = this._idCounter++;
         this._itemVOList.push(param1);
         this._itemCount = this._itemVOList.length;
      }
      
      public function removeContent(param1:ScrollItemVO) : void
      {
         if(!this._itemVOList)
         {
            return;
         }
         this._itemVOList.splice(this._itemVOList.indexOf(param1),1);
         this._itemCount = this._itemVOList.length;
      }
      
      public function initList(param1:int = 0, param2:Boolean = false) : void
      {
         this.updateItemList();
         this.updateActiveStates();
      }
      
      protected function updateItemList(param1:int = 0) : void
      {
         var _loc3_:ScrollItem = null;
         var _loc4_:int = 0;
         this._currentStartIndex = param1;
         var _loc2_:int = 0;
         while(_loc2_ < this._itemsVisibleAtOnce)
         {
            _loc3_ = this._itemVEList[_loc2_];
            _loc4_ = _loc2_ + param1;
            if(_loc4_ < this._itemCount)
            {
               _loc3_.fillWithContent(this._itemVOList[_loc4_]);
               _loc3_.show();
               _loc3_.addEventListener(ScrollItemEvent.CLICK,this.onMouseClickOnItem);
               _loc3_.addEventListener(ScrollItemEvent.ROLL_OVER,this.onMouseRollOverItem);
               _loc3_.addEventListener(ScrollItemEvent.ROLL_OUT,this.onMouseRollOutItem);
            }
            else
            {
               _loc3_.hide();
               _loc3_.removeEventListener(ScrollItemEvent.CLICK,this.onMouseClickOnItem);
               _loc3_.removeEventListener(ScrollItemEvent.ROLL_OVER,this.onMouseRollOverItem);
               _loc3_.removeEventListener(ScrollItemEvent.ROLL_OUT,this.onMouseRollOutItem);
            }
            _loc2_++;
         }
      }
      
      protected function onMouseClickOnItem(param1:ScrollItemEvent) : void
      {
         dispatchEvent(new ScrollItemEvent(ScrollItemEvent.CLICK,param1.scrollItem,param1.originTarget));
      }
      
      private function onMouseRollOverItem(param1:ScrollItemEvent) : void
      {
         dispatchEvent(new ScrollItemEvent(ScrollItemEvent.ROLL_OVER,param1.scrollItem,param1.originTarget));
      }
      
      private function onMouseRollOutItem(param1:ScrollItemEvent) : void
      {
         dispatchEvent(new ScrollItemEvent(ScrollItemEvent.ROLL_OUT,param1.scrollItem,param1.originTarget));
      }
      
      public function setActiveItemVO(param1:int, param2:Boolean, param3:Boolean = false) : void
      {
         var _loc4_:int = 0;
         var _loc5_:ScrollItemVO = null;
         if(param1 > this._itemVOList.length)
         {
            return;
         }
         if(param3)
         {
            this._itemVOList[param1].active = param2;
         }
         else
         {
            _loc4_ = 0;
            while(_loc4_ < this._itemVOList.length)
            {
               _loc5_ = this._itemVOList[_loc4_];
               _loc5_.active = param1 == _loc5_.id;
               _loc4_++;
            }
         }
         this.updateActiveStates();
      }
      
      public function isItemActive(param1:int) : Boolean
      {
         return Boolean(this._itemVOList[param1]) && this._itemVOList[param1].active;
      }
      
      protected function updateActiveStates() : void
      {
         var _loc2_:ScrollItem = null;
         var _loc1_:int = 0;
         while(_loc1_ < this._itemVEList.length)
         {
            _loc2_ = this._itemVEList[_loc1_];
            if(Boolean(_loc2_) && Boolean(_loc2_.scrollItemVO))
            {
               _loc2_.isActive = this._itemVEList[_loc1_].scrollItemVO.active;
            }
            _loc1_++;
         }
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         switch(param1.target)
         {
            case this._componentDisp.btn_up:
               this.naviUp();
               break;
            case this._componentDisp.btn_down:
               this.naviDown();
         }
      }
      
      public function remove() : void
      {
         var _loc1_:int = 0;
         while(_loc1_ < this._itemsVisibleAtOnce)
         {
            this._itemVEList[_loc1_].remove();
            _loc1_++;
         }
         this._componentDisp.removeEventListener(MouseEvent.CLICK,this.onClick);
      }
      
      public function resetItems() : void
      {
         var _loc2_:ScrollItem = null;
         var _loc1_:int = 0;
         while(_loc1_ < this._itemsVisibleAtOnce)
         {
            _loc2_ = this._itemVEList[_loc1_];
            _loc2_.reset();
            _loc1_++;
         }
      }
      
      public function clear() : void
      {
         var _loc2_:ScrollItem = null;
         this._itemVOList = new Vector.<ScrollItemVO>();
         this._itemCount = 0;
         this._idCounter = 0;
         var _loc1_:int = 0;
         while(_loc1_ < this._itemsVisibleAtOnce)
         {
            _loc2_ = this._itemVEList[_loc1_];
            _loc2_.hide();
            _loc1_++;
         }
      }
      
      public function get itemsVisibleAtOnce() : int
      {
         return this._itemsVisibleAtOnce;
      }
      
      public function get currentStartIndex() : int
      {
         return this._currentStartIndex;
      }
      
      public function get voList() : Vector.<ScrollItemVO>
      {
         return this._itemVOList;
      }
      
      public function get veList() : Vector.<ScrollItem>
      {
         return this._itemVEList;
      }
      
      public function updateNavi() : void
      {
      }
      
      protected function naviUp() : void
      {
      }
      
      protected function naviDown() : void
      {
      }
   }
}

