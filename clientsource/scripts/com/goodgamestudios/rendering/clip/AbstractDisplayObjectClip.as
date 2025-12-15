package com.goodgamestudios.rendering.clip
{
   import com.goodgamestudios.rendering.analyse.ClipLayerInfo;
   import com.goodgamestudios.rendering.components.ClipColor;
   import com.goodgamestudios.rendering.components.ClipSizeComponent;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.geom.Rectangle;
   
   public class AbstractDisplayObjectClip extends AbstractGoodgameClip
   {
      
      protected var hasSubLayer:Boolean;
      
      protected var _clipColor:Vector.<ClipColor>;
      
      protected var _animationColorChange:Boolean;
      
      protected var _clipLayerInfo:ClipLayerInfo;
      
      protected var _clipBounds:Rectangle = new Rectangle();
      
      protected var currentDisplayObject:DisplayObject;
      
      public function AbstractDisplayObjectClip()
      {
         super();
         addEventListener(Event.REMOVED_FROM_STAGE,this.handleRemovedFromStage);
      }
      
      public function set isInteractive(param1:Boolean) : void
      {
         mouseChildren = param1;
         mouseEnabled = param1;
      }
      
      public function set colorData(param1:Vector.<ClipColor>) : void
      {
         this._clipColor = param1;
      }
      
      public function get clipLayerInfo() : ClipLayerInfo
      {
         return this._clipLayerInfo;
      }
      
      public function get clipBounds() : Rectangle
      {
         return this._clipBounds;
      }
      
      protected function initCurrentClip(param1:Class) : void
      {
         var _loc2_:MovieClip = null;
         var _loc3_:ClipColor = null;
         var _loc4_:int = 0;
         var _loc5_:MovieClip = null;
         if(param1)
         {
            this.currentDisplayObject = new param1() as DisplayObject;
            if(Boolean(this._clipColor) && this._clipColor.length > 0)
            {
               for each(_loc3_ in this._clipColor)
               {
                  _loc3_.colorClip(this.currentDisplayObject);
               }
            }
            _loc2_ = this.currentDisplayObject as MovieClip;
            if(Boolean(_loc2_) && _loc2_.framesLoaded >= 1)
            {
               _endFrame = (this.currentDisplayObject as MovieClip).framesLoaded;
               if(this.hasSubLayer)
               {
                  _loc4_ = 0;
                  while(_loc4_ < _loc2_.numChildren - 1)
                  {
                     _loc5_ = _loc2_.getChildAt(_loc4_) as MovieClip;
                     if(_loc5_)
                     {
                        _endFrame = Math.max(_endFrame,_loc5_.framesLoaded);
                     }
                     _loc4_++;
                  }
               }
            }
            else
            {
               _endFrame = 1;
            }
            if(_running)
            {
               play();
            }
            else
            {
               stop();
            }
            this.refreshBounds(this.currentDisplayObject);
            if(this.currentDisplayObject is MovieClip)
            {
               (this.currentDisplayObject as MovieClip).gotoAndStop(1);
            }
            this.jumpToFrame(1);
            addChild(this.currentDisplayObject);
         }
      }
      
      override protected function jumpToFrame(param1:int) : void
      {
         var _loc2_:MovieClip = null;
         var _loc3_:int = 0;
         var _loc4_:MovieClip = null;
         var _loc5_:ClipColor = null;
         var _loc6_:String = null;
         if(param1 > 0)
         {
            _currentFrame = param1;
            _loc2_ = this.currentDisplayObject as MovieClip;
            if(_loc2_)
            {
               _loc2_.gotoAndStop(_currentFrame);
               if(this.hasSubLayer)
               {
                  _loc3_ = 0;
                  while(_loc3_ < _loc2_.numChildren - 1)
                  {
                     _loc4_ = _loc2_.getChildAt(_loc3_) as MovieClip;
                     if(_loc4_)
                     {
                        _loc4_.gotoAndStop(_currentFrame % _loc4_.totalFrames == 0 ? _loc4_.totalFrames : _currentFrame % _loc4_.totalFrames);
                     }
                     _loc3_++;
                  }
               }
               if(this._animationColorChange && this._clipColor && this._clipColor.length > 0)
               {
                  for each(_loc5_ in this._clipColor)
                  {
                     _loc5_.colorClip(this.currentDisplayObject);
                  }
               }
            }
         }
         else
         {
            _loc6_ = "cannot jump to frame. invalid frame number: " + param1;
         }
      }
      
      private function handleRemovedFromStage(param1:Event) : void
      {
         if(_clipSizeComponent)
         {
            _clipSizeComponent.clipSizeChanged.removeAll();
         }
         removeEventListener(Event.REMOVED_FROM_STAGE,this.handleRemovedFromStage);
         stop();
      }
      
      override public function set clipSizeComponent(param1:ClipSizeComponent) : void
      {
         _clipSizeComponent = param1;
         if(_clipSizeComponent)
         {
            _clipSizeComponent.setImageSize(this,this._clipBounds);
            _clipSizeComponent.clipSizeChanged.dispatch(this);
         }
      }
      
      private function addToClipBounds(param1:Rectangle) : void
      {
         this._clipBounds = this._clipBounds.union(param1);
      }
      
      protected function refreshBounds(param1:DisplayObject) : void
      {
         var _loc2_:MovieClip = null;
         var _loc3_:int = 0;
         this._clipBounds = new Rectangle();
         if(param1 is MovieClip)
         {
            _loc2_ = param1 as MovieClip;
            _loc3_ = 1;
            while(_loc3_ <= _loc2_.framesLoaded)
            {
               _loc2_.gotoAndStop(_loc3_);
               this.addToClipBounds(_loc2_.getBounds(null));
               _loc3_++;
            }
         }
         else if(param1 is Sprite)
         {
            this.addToClipBounds(param1.getBounds(null));
         }
         if(_clipSizeComponent)
         {
            _clipSizeComponent.setImageSize(this,this._clipBounds);
            _clipSizeComponent.clipSizeChanged.dispatch(this);
         }
      }
      
      public function get currentshownDisplayObject() : DisplayObject
      {
         return this.currentDisplayObject;
      }
      
      public function get animationColorChange() : Boolean
      {
         return this._animationColorChange;
      }
      
      public function set animationColorChange(param1:Boolean) : void
      {
         this._animationColorChange = param1;
      }
      
      public function get clipColor() : Vector.<ClipColor>
      {
         return this._clipColor;
      }
      
      public function set clipColor(param1:Vector.<ClipColor>) : void
      {
         this._clipColor = param1;
      }
   }
}

