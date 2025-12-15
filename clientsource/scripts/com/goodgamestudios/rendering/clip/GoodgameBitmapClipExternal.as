package com.goodgamestudios.rendering.clip
{
   import com.goodgamestudios.rendering.GoodgameBitmapEngine;
   import com.goodgamestudios.rendering.clipsource.FrameStrip;
   import com.goodgamestudios.rendering.clipsource.IClipSource;
   import com.goodgamestudios.rendering.clipsource.IExternalClipSource;
   import com.goodgamestudios.rendering.components.ClipSizeComponent;
   import com.pooling.IPoolable;
   import org.osflash.signals.Signal;
   
   public class GoodgameBitmapClipExternal extends GoodgameBitmapClip implements IPoolable
   {
      
      protected var _currentSource:IClipSource;
      
      private var sourcePlaceholder:IClipSource;
      
      private var _clipLoaded:Signal = new Signal(GoodgameBitmapClipExternal);
      
      public function GoodgameBitmapClipExternal(param1:IExternalClipSource = null, param2:uint = 24, param3:Boolean = true, param4:IClipSource = null)
      {
         this.sourcePlaceholder = param4;
         super(param1 as IClipSource,param2,param3);
      }
      
      public function get clipLoaded() : Signal
      {
         return this._clipLoaded;
      }
      
      override protected function get frameStrip() : FrameStrip
      {
         if(this._currentSource)
         {
            return this._currentSource.frameStrip;
         }
         return null;
      }
      
      override protected function get startFrame() : int
      {
         if(this._currentSource == this.sourcePlaceholder)
         {
            return 1;
         }
         return _startFrame;
      }
      
      override public function get endFrame() : int
      {
         if(!this._currentSource)
         {
            return 1;
         }
         if(this._currentSource == this.sourcePlaceholder)
         {
            return this.sourcePlaceholder.frameStrip.frameAmount;
         }
         return _endFrame;
      }
      
      override public function set clipSizeComponent(param1:ClipSizeComponent) : void
      {
         _clipSizeComponent = param1;
         if(Boolean(_clipSizeComponent) && Boolean(this._currentSource))
         {
            _clipSizeComponent.setImageSize(this,this._currentSource.clipBounds);
            _clipSizeComponent.clipSizeChanged.dispatch(this);
         }
      }
      
      override protected function init() : void
      {
         var _loc1_:IExternalClipSource = source as IExternalClipSource;
         this._currentSource = this.sourcePlaceholder;
         if(this._currentSource)
         {
            bmpImage.scaleX = bmpImage.scaleY = 1 / this._currentSource.scaleFactor;
         }
         if(_loc1_)
         {
            if(!_loc1_.isLoaded)
            {
               if(this.sourcePlaceholder)
               {
                  if(clipSizeComponent)
                  {
                     clipSizeComponent.setImageSize(this,this._currentSource.clipBounds);
                  }
                  play();
               }
               _loc1_.clipLoadedAndConverted.addOnce(this.onLoaded);
            }
            else
            {
               this.onLoaded(_loc1_);
            }
         }
      }
      
      private function onLoaded(param1:IExternalClipSource) : void
      {
         if(GoodgameBitmapEngine.instance.debugShowPlaceholder)
         {
            return;
         }
         this._currentSource = source;
         bmpImage.scaleX = bmpImage.scaleY = 1 / this._currentSource.scaleFactor;
         this.sourcePlaceholder = null;
         if(clipSizeComponent)
         {
            clipSizeComponent.setImageSize(this,this._currentSource.clipBounds);
            clipSizeComponent.clipSizeChanged.dispatch(this);
         }
         if(_endFrame == 0)
         {
            _endFrame = this._currentSource.frameStrip.frameAmount;
         }
         jumpToFrame(_startFrame);
         if(this.frameStrip.hasMultipleFrames && _running)
         {
            play();
         }
         else
         {
            stop();
         }
         this._clipLoaded.dispatch(this);
      }
      
      protected function get currentSource() : IClipSource
      {
         return this._currentSource;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         this.sourcePlaceholder = null;
         this._currentSource = null;
         this._clipLoaded.removeAll();
      }
      
      public function get destroyed() : Boolean
      {
         return false;
      }
      
      public function renew(... rest) : void
      {
         this.sourcePlaceholder = rest[0][3];
         source = rest[0][0];
         targetFps = rest[0][1];
         _running = rest[0][2];
         this.init();
      }
      
      public function destroy() : void
      {
         this.dispose();
      }
   }
}

