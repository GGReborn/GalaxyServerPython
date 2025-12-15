package com.goodgamestudios.rendering.components
{
   import com.goodgamestudios.rendering.clip.IGoodgameClip;
   import flash.display.Sprite;
   import flash.geom.Rectangle;
   import org.osflash.signals.Signal;
   
   public class ClipSizeComponent
   {
      
      private var _maxWidth:int;
      
      private var _maxHeight:int;
      
      private var _maxScale:Number;
      
      private var _minScale:Number;
      
      private var _offsetX:int;
      
      private var _offsetY:int;
      
      private var _scaleFactor:Number;
      
      protected var _clipSizeChanged:Signal = new Signal(IGoodgameClip);
      
      public function ClipSizeComponent(param1:int, param2:int, param3:Number = -1, param4:Number = -1)
      {
         super();
         this._maxWidth = param1;
         this._maxHeight = param2;
         this._maxScale = param3;
         this._minScale = param4;
      }
      
      public function get offsetX() : int
      {
         return this._offsetX;
      }
      
      public function get offsetY() : int
      {
         return this._offsetY;
      }
      
      public function get clipSizeChanged() : Signal
      {
         return this._clipSizeChanged;
      }
      
      public function setImageSize(param1:Sprite, param2:Rectangle) : void
      {
         this._scaleFactor = this.getScaleFactor(param2);
         if(this._maxScale != -1)
         {
            this._scaleFactor = Math.min(this._maxScale,this._scaleFactor);
         }
         if(this._minScale != -1)
         {
            this._scaleFactor = Math.max(this._minScale,this._scaleFactor);
         }
         this._offsetX = -(param2.width * this._scaleFactor / 2 + param2.left * this._scaleFactor);
         this._offsetY = -(param2.height * this._scaleFactor / 2 + param2.top * this._scaleFactor);
         param1.scaleX = param1.scaleY = this._scaleFactor;
      }
      
      private function getScaleFactor(param1:Rectangle) : Number
      {
         var _loc2_:Number = this._maxWidth / param1.width;
         if(param1.height * _loc2_ > this._maxHeight)
         {
            _loc2_ = this._maxHeight / param1.height;
         }
         return _loc2_;
      }
      
      public function destroy() : void
      {
         this._clipSizeChanged.removeAll();
      }
   }
}

