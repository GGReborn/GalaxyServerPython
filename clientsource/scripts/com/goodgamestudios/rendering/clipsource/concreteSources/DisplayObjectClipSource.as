package com.goodgamestudios.rendering.clipsource.concreteSources
{
   import com.goodgamestudios.rendering.GoodgameBitmapEngine;
   import com.goodgamestudios.rendering.analyse.ClipLayerInfo;
   import com.goodgamestudios.rendering.clipsource.AbstractClipSource;
   import com.goodgamestudios.rendering.clipsource.FlattenedImage;
   import com.goodgamestudios.rendering.clipsource.FrameStrip;
   import com.goodgamestudios.rendering.clipsource.IClipSource;
   import com.goodgamestudios.rendering.components.ClipColor;
   import com.goodgamestudios.rendering.container.DisplayObjectClipContainer;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.display.StageQuality;
   import flash.geom.Matrix;
   import flash.geom.Rectangle;
   import flash.utils.getQualifiedClassName;
   
   public class DisplayObjectClipSource extends AbstractClipSource implements IClipSource
   {
      
      private static var containerRegPointFinder:Sprite = new Sprite();
      
      private static var regPointFinder:Rectangle = new Rectangle();
      
      protected var hasSubLayer:Boolean = false;
      
      protected var _layerInfo:ClipLayerInfo;
      
      private var _scaleFactor:Number = 1;
      
      protected var sourceClass:Class;
      
      protected var sourceClassName:String;
      
      public function DisplayObjectClipSource()
      {
         super();
      }
      
      public function get layerInfo() : ClipLayerInfo
      {
         return this._layerInfo;
      }
      
      public function get scaleFactor() : Number
      {
         return this._scaleFactor;
      }
      
      public function convertClass(param1:Class, param2:Vector.<ClipColor> = null, param3:uint = 0, param4:Boolean = false) : void
      {
         this.sourceClass = param1;
         _colorData = param2;
         this.debugColor = param3;
         this.hasSubLayer = param4;
         _cacheId = getQualifiedClassName(this.sourceClass);
         _framesStrip = this.convertDisplayObjectContainer(new this.sourceClass());
      }
      
      final protected function convertDisplayObjectContainer(param1:Object) : FrameStrip
      {
         var _loc2_:Bitmap = null;
         var _loc3_:Sprite = null;
         if(param1 is DisplayObjectClipContainer)
         {
            this._layerInfo = new ClipLayerInfo(param1 as DisplayObjectClipContainer);
         }
         if(param1 is MovieClip)
         {
            return this.convertMovieClip(param1 as MovieClip);
         }
         if(param1 is Sprite)
         {
            return this.convertSprite(param1 as Sprite);
         }
         if(param1 is BitmapData)
         {
            _loc2_ = new Bitmap(param1 as BitmapData);
            _loc3_ = new Sprite();
            _loc3_.addChild(_loc2_);
            return this.convertSprite(_loc3_);
         }
         return null;
      }
      
      private function convertMovieClip(param1:MovieClip) : FrameStrip
      {
         var _loc2_:ClipColor = null;
         var _loc3_:int = 0;
         var _loc4_:MovieClip = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         if(_colorData)
         {
            for each(_loc2_ in _colorData)
            {
               _loc2_.colorClip(param1);
            }
         }
         if(this.hasSubLayer)
         {
            _loc3_ = 0;
            _loc5_ = 0;
            while(_loc5_ < param1.numChildren - 1)
            {
               _loc4_ = param1.getChildAt(_loc5_) as MovieClip;
               _loc3_ = Math.max(_loc3_,_loc4_.framesLoaded);
               _loc5_++;
            }
            _loc4_ = null;
            _loc6_ = 1;
            while(_loc6_ < _loc3_)
            {
               _loc7_ = 0;
               while(_loc7_ < param1.numChildren - 1)
               {
                  _loc4_ = param1.getChildAt(_loc7_) as MovieClip;
                  _loc4_.gotoAndStop(_loc6_);
                  _loc7_++;
               }
               _framesStrip.addFrame(this.renderSingleFrame(param1));
               _loc6_++;
            }
         }
         else
         {
            _loc8_ = 1;
            while(_loc8_ < param1.framesLoaded + 1)
            {
               param1.gotoAndStop(_loc8_);
               _framesStrip.addFrame(this.renderSingleFrame(param1));
               _loc8_++;
            }
         }
         return _framesStrip;
      }
      
      private function convertSprite(param1:Sprite) : FrameStrip
      {
         _framesStrip.addFrame(this.renderSingleFrame(param1));
         return _framesStrip;
      }
      
      protected function renderSingleFrame(param1:DisplayObjectContainer) : FlattenedImage
      {
         containerRegPointFinder.addChild(param1);
         regPointFinder = containerRegPointFinder.getBounds(param1);
         containerRegPointFinder.removeChild(param1);
         addToClipBounds(regPointFinder);
         var _loc2_:int = Math.ceil(param1.width * this._scaleFactor);
         var _loc3_:int = Math.ceil(param1.height * this._scaleFactor);
         var _loc4_:int = -Math.floor(regPointFinder.x * this._scaleFactor);
         _loc2_ += Math.ceil(Math.abs(_loc4_ + regPointFinder.x));
         var _loc5_:int = -Math.floor(regPointFinder.y * this._scaleFactor);
         _loc3_ += Math.ceil(Math.abs(_loc5_ + regPointFinder.y));
         var _loc6_:FlattenedImage = new FlattenedImage(_loc2_,_loc3_,_loc4_,_loc5_,debugColor);
         var _loc7_:Matrix = new Matrix();
         _loc7_.scale(this._scaleFactor,this._scaleFactor);
         _loc7_.translate(_loc6_.registrationPointX,_loc6_.registrationPointY);
         var _loc8_:String = GoodgameBitmapEngine.stage.quality;
         GoodgameBitmapEngine.stage.quality = StageQuality.HIGH;
         _loc6_.draw(param1,_loc7_,null,null,null,true);
         GoodgameBitmapEngine.stage.quality = _loc8_;
         return _loc6_;
      }
   }
}

