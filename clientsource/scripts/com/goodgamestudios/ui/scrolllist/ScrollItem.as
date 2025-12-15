package com.goodgamestudios.ui.scrolllist
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   public class ScrollItem extends MovieClip
   {
      
      protected var _isActive:Boolean = false;
      
      protected var _scrollItemVO:ScrollItemVO;
      
      protected var _genericVO:Object;
      
      protected var _disp:MovieClip;
      
      public function ScrollItem(param1:MovieClip)
      {
         super();
         this._disp = param1;
         this._disp.addEventListener(MouseEvent.CLICK,this.onMouseClick);
         this._disp.addEventListener(MouseEvent.ROLL_OVER,this.onRollOver);
         this._disp.addEventListener(MouseEvent.ROLL_OUT,this.onRollOut);
      }
      
      protected function onMouseClick(param1:MouseEvent) : void
      {
         dispatchEvent(new ScrollItemEvent(ScrollItemEvent.CLICK,this,param1.target));
      }
      
      protected function onRollOver(param1:MouseEvent) : void
      {
         dispatchEvent(new ScrollItemEvent(ScrollItemEvent.ROLL_OVER,this,param1.target));
      }
      
      protected function onRollOut(param1:MouseEvent) : void
      {
         dispatchEvent(new ScrollItemEvent(ScrollItemEvent.ROLL_OUT,this,param1.target));
      }
      
      final public function fillWithContent(param1:ScrollItemVO) : void
      {
         this._scrollItemVO = param1;
         this.customFillItem();
      }
      
      protected function customFillItem() : void
      {
      }
      
      public function show() : void
      {
         this._disp.visible = true;
      }
      
      public function hide() : void
      {
         this._disp.visible = false;
      }
      
      public function reset() : void
      {
      }
      
      public function get isActive() : Boolean
      {
         return this._isActive;
      }
      
      protected function onActiveStateChange() : void
      {
      }
      
      public function set isActive(param1:Boolean) : void
      {
         this._isActive = param1;
         this.onActiveStateChange();
      }
      
      public function get disp() : MovieClip
      {
         return this._disp;
      }
      
      public function remove() : void
      {
         this._disp.removeEventListener(MouseEvent.CLICK,this.onMouseClick);
         this._disp.removeEventListener(MouseEvent.ROLL_OUT,this.onRollOut);
         this._disp.removeEventListener(MouseEvent.ROLL_OVER,this.onRollOver);
      }
      
      public function get scrollItemVO() : ScrollItemVO
      {
         return this._scrollItemVO;
      }
      
      public function set scrollItemVO(param1:ScrollItemVO) : void
      {
         this._scrollItemVO = param1;
      }
   }
}

