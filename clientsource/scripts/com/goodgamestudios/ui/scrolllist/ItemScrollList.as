package com.goodgamestudios.ui.scrolllist
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   public class ItemScrollList extends ItemList
   {
      
      private var _scrollLayer:MovieClip;
      
      private var _hideButtons:Boolean = true;
      
      private var _locked:Boolean = false;
      
      protected var _scrollStep:int = 1;
      
      public function ItemScrollList(param1:MovieClip, param2:MovieClip = null)
      {
         super(param1);
         this._scrollLayer = param2;
         if(this._scrollLayer)
         {
            this._scrollLayer.addEventListener(MouseEvent.MOUSE_WHEEL,this.onMouseWheel);
         }
         else
         {
            _componentDisp.addEventListener(MouseEvent.MOUSE_WHEEL,this.onMouseWheel);
         }
      }
      
      override public function initList(param1:int = 0, param2:Boolean = false) : void
      {
         if(param2)
         {
            this.updateItemList(Math.max(param1,0));
         }
         else
         {
            this.updateItemList(Math.min(param1,Math.max(_itemCount - _itemsVisibleAtOnce,0)));
         }
         updateActiveStates();
      }
      
      override protected function updateItemList(param1:int = 0) : void
      {
         var _loc2_:int = 0;
         super.updateItemList(param1);
         if(this._hideButtons)
         {
            this.btn_up.visible = _currentStartIndex > 0;
            this.btn_down.visible = _currentStartIndex < _itemCount - _itemsVisibleAtOnce;
         }
         else
         {
            if(this.btn_up.basicButton)
            {
               this.btn_up.basicButton.enableButton = _currentStartIndex > 0;
               this.btn_down.basicButton.enableButton = _currentStartIndex < _itemCount - _itemsVisibleAtOnce;
            }
            else
            {
               this.btn_up.enableButton = _currentStartIndex > 0;
               this.btn_down.enableButton = _currentStartIndex < _itemCount - _itemsVisibleAtOnce;
            }
            this.btn_up.visible = true;
            this.btn_down.visible = true;
         }
         if(_componentDisp.txt_index)
         {
            _loc2_ = _itemCount > 0 ? 1 : 0;
            _componentDisp.txt_index.text = Math.max(_loc2_,Math.ceil(_currentStartIndex / this._scrollStep)) + " / " + Math.ceil(_itemCount / this._scrollStep);
         }
      }
      
      private function onMouseWheel(param1:MouseEvent) : void
      {
         if(param1.delta > 0)
         {
            this.naviUp();
         }
         else if(param1.delta < 0)
         {
            this.naviDown();
         }
      }
      
      override protected function naviUp() : void
      {
         if(this._locked)
         {
            return;
         }
         if(_currentStartIndex > 0)
         {
            this.updateItemList(Math.max(0,_currentStartIndex - this._scrollStep));
         }
         updateActiveStates();
         dispatchEvent(new ScrollItemEvent(ScrollItemEvent.ON_SCROLL,null,null));
      }
      
      override protected function naviDown() : void
      {
         if(this._locked)
         {
            return;
         }
         if(_currentStartIndex < _itemCount - _itemsVisibleAtOnce)
         {
            this.updateItemList(_currentStartIndex + this._scrollStep);
         }
         updateActiveStates();
         dispatchEvent(new ScrollItemEvent(ScrollItemEvent.ON_SCROLL,null,null));
      }
      
      public function set scrollStep(param1:int) : void
      {
         this._scrollStep = param1;
      }
      
      public function get hideButtons() : Boolean
      {
         return this._hideButtons;
      }
      
      public function set hideButtons(param1:Boolean) : void
      {
         this._hideButtons = param1;
      }
      
      protected function get btn_up() : MovieClip
      {
         return _componentDisp.btn_up;
      }
      
      protected function get btn_down() : MovieClip
      {
         return _componentDisp.btn_down;
      }
      
      override public function remove() : void
      {
         if(this._scrollLayer)
         {
            this._scrollLayer.removeEventListener(MouseEvent.MOUSE_WHEEL,this.onMouseWheel);
         }
         else
         {
            _componentDisp.removeEventListener(MouseEvent.MOUSE_WHEEL,this.onMouseWheel);
         }
         super.remove();
      }
      
      public function lockList() : void
      {
         this._locked = true;
      }
      
      public function unlockList() : void
      {
         this._locked = false;
      }
      
      public function get locked() : Boolean
      {
         return this._locked;
      }
   }
}

