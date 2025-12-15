package com.goodgamestudios.rendering.components
{
   import com.goodgamestudios.rendering.clip.IGoodgameBitmapClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.utils.getTimer;
   
   public final class InteractiveBitmapClipComponent
   {
      
      private static const BASE_POINT:Point = new Point();
      
      private var _threshold:uint = 0;
      
      private var _transparentMode:Boolean = false;
      
      private var _bitmapHit:Boolean = false;
      
      private var _mousePoint:Point = new Point();
      
      private var _nextUpdateTimestamp:int;
      
      private const MOUSE_UPDATE_INTERVAL:int = int(1000 / 24);
      
      private var componentOwner:IGoodgameBitmapClip;
      
      public function InteractiveBitmapClipComponent(param1:IGoodgameBitmapClip)
      {
         super();
         this.componentOwner = param1;
         this.activateMouseTrap();
      }
      
      public function get alphaTolerance() : uint
      {
         return this._threshold;
      }
      
      public function set alphaTolerance(param1:uint) : void
      {
         this._threshold = Math.min(255,param1);
      }
      
      private function activateMouseTrap() : void
      {
         this.componentOwner.addEventListener(MouseEvent.MOUSE_OVER,this.captureMouseEvent);
         this.componentOwner.addEventListener(MouseEvent.MOUSE_OUT,this.captureMouseEvent);
         this.componentOwner.addEventListener(MouseEvent.ROLL_OVER,this.captureMouseEvent);
         this.componentOwner.addEventListener(MouseEvent.ROLL_OUT,this.captureMouseEvent);
         this.componentOwner.addEventListener(MouseEvent.MOUSE_MOVE,this.captureMouseEvent);
      }
      
      private function deactivateMouseTrap() : void
      {
         this.componentOwner.removeEventListener(MouseEvent.MOUSE_OVER,this.captureMouseEvent);
         this.componentOwner.removeEventListener(MouseEvent.MOUSE_OUT,this.captureMouseEvent);
         this.componentOwner.removeEventListener(MouseEvent.ROLL_OVER,this.captureMouseEvent);
         this.componentOwner.removeEventListener(MouseEvent.ROLL_OUT,this.captureMouseEvent);
         this.componentOwner.removeEventListener(MouseEvent.MOUSE_MOVE,this.captureMouseEvent);
      }
      
      private function captureMouseEvent(param1:Event) : void
      {
         if(!this._transparentMode)
         {
            if(param1.type == MouseEvent.MOUSE_OVER || param1.type == MouseEvent.ROLL_OVER)
            {
               this._transparentMode = true;
               this.componentOwner.mouseEnabled = false;
               this.componentOwner.addEventListener(Event.ENTER_FRAME,this.trackMouseWhileInBounds,false,1,true);
               this.trackMouseWhileInBounds();
            }
         }
         if(!this._bitmapHit)
         {
            param1.stopImmediatePropagation();
         }
      }
      
      private function trackMouseWhileInBounds(param1:Event = null) : void
      {
         var _loc3_:Point = null;
         var _loc2_:int = getTimer();
         if(_loc2_ > this._nextUpdateTimestamp)
         {
            if(this.bitmapHitTest() != this._bitmapHit)
            {
               this._bitmapHit = !this._bitmapHit;
               if(this._bitmapHit)
               {
                  this.deactivateMouseTrap();
                  this._transparentMode = false;
                  this.componentOwner.mouseEnabled = true;
               }
               else if(!this._bitmapHit)
               {
                  this._transparentMode = true;
                  this.componentOwner.mouseEnabled = false;
               }
            }
            _loc3_ = this.componentOwner.bmpImage.localToGlobal(this._mousePoint);
            if(!this.componentOwner.hitTestPoint(_loc3_.x,_loc3_.y,true))
            {
               this.componentOwner.removeEventListener(Event.ENTER_FRAME,this.trackMouseWhileInBounds);
               this._transparentMode = false;
               this.componentOwner.mouseEnabled = true;
               this.activateMouseTrap();
            }
            this._nextUpdateTimestamp = _loc2_ + this.MOUSE_UPDATE_INTERVAL;
         }
      }
      
      private function bitmapHitTest() : Boolean
      {
         this._mousePoint.x = this.componentOwner.bmpImage.mouseX;
         this._mousePoint.y = this.componentOwner.bmpImage.mouseY;
         return this.componentOwner.bmpImage.bitmapData.hitTest(BASE_POINT,this._threshold,this._mousePoint);
      }
      
      public function dispose() : void
      {
         this.deactivateMouseTrap();
      }
   }
}

