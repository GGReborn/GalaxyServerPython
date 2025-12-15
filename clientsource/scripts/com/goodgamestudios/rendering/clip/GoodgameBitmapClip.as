package com.goodgamestudios.rendering.clip
{
   import com.goodgamestudios.rendering.GoodgameBitmapEngine;
   import com.goodgamestudios.rendering.clipsource.FlattenedImage;
   import com.goodgamestudios.rendering.clipsource.FrameStrip;
   import com.goodgamestudios.rendering.clipsource.IClipSource;
   import com.goodgamestudios.rendering.components.ClipSizeComponent;
   import com.goodgamestudios.rendering.components.InteractiveBitmapClipComponent;
   import flash.display.Bitmap;
   import flash.events.Event;
   import flash.geom.Point;
   
   public class GoodgameBitmapClip extends AbstractGoodgameClip implements IGoodgameBitmapClip
   {
      
      private static const BASE_POINT:Point = new Point();
      
      private static const HIT_TEST_POINT:Point = new Point();
      
      protected var _bmpImage:Bitmap = new Bitmap();
      
      protected var source:IClipSource;
      
      protected var currentFrameImage:FlattenedImage;
      
      protected var frameIndex:uint;
      
      protected var _interactiveComponent:InteractiveBitmapClipComponent;
      
      private var _isInteractive:Boolean = false;
      
      public function GoodgameBitmapClip(param1:IClipSource, param2:uint = 24, param3:Boolean = true)
      {
         super();
         animationManager = GoodgameBitmapEngine.instance.animationManager;
         mouseChildren = false;
         mouseEnabled = false;
         this.source = param1;
         targetFps = param2;
         _running = param3;
         _startFrame = 1;
         addChild(this.bmpImage);
         addEventListener(Event.REMOVED_FROM_STAGE,this.handleRemovedFromStage);
         if(clipSizeComponent)
         {
            clipSizeComponent.setImageSize(this,this.source.clipBounds);
         }
         this.init();
      }
      
      public function get bmpImage() : Bitmap
      {
         return this._bmpImage;
      }
      
      protected function get frameStrip() : FrameStrip
      {
         if(this.source)
         {
            return this.source.frameStrip;
         }
         return null;
      }
      
      public function get interactiveComponent() : InteractiveBitmapClipComponent
      {
         return this._interactiveComponent;
      }
      
      public function dispose() : void
      {
         if(_clipSizeComponent)
         {
            _clipSizeComponent.destroy();
         }
      }
      
      override public function set clipSizeComponent(param1:ClipSizeComponent) : void
      {
         _clipSizeComponent = param1;
         if(_clipSizeComponent)
         {
            _clipSizeComponent.setImageSize(this,this.source.clipBounds);
            _clipSizeComponent.clipSizeChanged.dispatch(this);
         }
      }
      
      public function get isInteractive() : Boolean
      {
         return this._isInteractive;
      }
      
      public function set isInteractive(param1:Boolean) : void
      {
         if(!param1 && Boolean(this._interactiveComponent))
         {
            this._interactiveComponent.dispose();
            this._interactiveComponent = null;
         }
         this._isInteractive = param1;
         mouseChildren = false;
         mouseEnabled = this._isInteractive;
      }
      
      protected function init() : void
      {
         if(this.frameStrip)
         {
            _endFrame = this.frameStrip.frameAmount;
            if(this.frameStrip.hasMultipleFrames && _running)
            {
               play();
            }
            else
            {
               gotoAndStop(1);
            }
         }
      }
      
      public function isHit(param1:int, param2:int) : Boolean
      {
         HIT_TEST_POINT.x = this.bmpImage.mouseX;
         HIT_TEST_POINT.y = this.bmpImage.mouseY;
         if(this.bmpImage.bitmapData != null)
         {
            return this.bmpImage.bitmapData.hitTest(BASE_POINT,0,HIT_TEST_POINT);
         }
         return false;
      }
      
      private function handleRemovedFromStage(param1:Event) : void
      {
         if(this._interactiveComponent)
         {
            this._interactiveComponent.dispose();
         }
         this.dispose();
         removeEventListener(Event.REMOVED_FROM_STAGE,this.handleRemovedFromStage);
         stop();
      }
      
      override protected function jumpToFrame(param1:int) : void
      {
         var _loc2_:String = null;
         if(!this.frameStrip)
         {
            return;
         }
         if(Boolean(this.frameStrip) && param1 > 0)
         {
            _currentFrame = param1;
            this.frameIndex = _currentFrame - 1;
            this.currentFrameImage = this.frameStrip.getFrame(Math.min(this.frameIndex,this.frameStrip.frameAmount - 1));
            if(!this.currentFrameImage)
            {
               return;
            }
            this.bmpImage.bitmapData = this.currentFrameImage;
            this.bmpImage.smoothing = GoodgameBitmapEngine.instance.smoothing;
            this.bmpImage.pixelSnapping = GoodgameBitmapEngine.instance.pixelSnapping;
            this.bmpImage.x = 0 - this.currentFrameImage.registrationPointX;
            this.bmpImage.y = 0 - this.currentFrameImage.registrationPointY;
         }
         else
         {
            _loc2_ = "cannot jump to frame. invalid frame number: " + param1;
         }
      }
      
      public function traceDebugLog() : void
      {
      }
   }
}

