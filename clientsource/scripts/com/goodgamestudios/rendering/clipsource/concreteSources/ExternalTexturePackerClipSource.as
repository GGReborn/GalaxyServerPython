package com.goodgamestudios.rendering.clipsource.concreteSources
{
   import com.adobe.serialization.json.JSON;
   import com.goodgamestudios.graphics.utils.MovieClipHelper;
   import com.goodgamestudios.rendering.GoodgameBitmapEngine;
   import com.goodgamestudios.rendering.clipsource.FlattenedImage;
   import com.goodgamestudios.rendering.clipsource.FrameStrip;
   import com.goodgamestudios.rendering.components.ClipColor;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.events.Event;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import flash.utils.getDefinitionByName;
   import flash.utils.getQualifiedClassName;
   
   public class ExternalTexturePackerClipSource extends ExternalDisplayObjectClipSource
   {
      
      protected var animData:Array;
      
      protected var _sourceSizeW:int;
      
      protected var _sourceSizeH:int;
      
      public function ExternalTexturePackerClipSource()
      {
         super();
      }
      
      override protected function onLoaded(param1:Event = null) : void
      {
         var _loc6_:DisplayObject = null;
         if(param1 != null)
         {
            param1.target.removeEventListener(Event.COMPLETE,this.onLoaded);
         }
         var _loc2_:Object = GoodgameBitmapEngine.bulkLoader.getContent(_sourcePath);
         if(!_loc2_)
         {
            _clipLoadedAndConverted.removeAll();
            return;
         }
         var _loc3_:TextField = _loc2_[sourceClassName] as TextField;
         if(!_loc3_)
         {
            _clipLoadedAndConverted.removeAll();
            return;
         }
         var _loc4_:String = _loc3_.text;
         var _loc5_:Object = com.adobe.serialization.json.JSON.decode(_loc4_);
         this.animData = [];
         this.populateFrameArray(this.animData,_loc5_.frames);
         _isLoaded = true;
         sourceClass = getDefinitionByName(sourceClassName) as Class;
         this.convertClass(sourceClass,_colorData,debugColor,hasSubLayer);
         _clipLoadedAndConverted.dispatch(this);
         _clipLoadedAndConverted.removeAll();
         while(_loc2_.numChildren)
         {
            _loc6_ = _loc2_.getChildAt(0);
            MovieClipHelper.dissolveDisplayObjectContainer(_loc6_);
            _loc2_.removeChildAt(0);
         }
         if(_loc2_.parent)
         {
            _loc2_.parent.unload();
         }
         GoodgameBitmapEngine.bulkLoader.remove(_loc2_);
      }
      
      protected function populateFrameArray(param1:Array, param2:Object) : void
      {
         var _loc3_:Object = null;
         var _loc4_:Object = null;
         var _loc5_:String = null;
         var _loc6_:Array = param2 as Array;
         for(_loc5_ in param2)
         {
            _loc3_ = param2[_loc5_];
            this._sourceSizeW = _loc3_.sourceSize.w;
            this._sourceSizeH = _loc3_.sourceSize.h;
            _loc4_ = _loc3_.frame;
            _loc4_.sortID = _loc5_;
            _loc4_.offX = 0;
            _loc4_.offY = 0;
            _loc4_.offX = _loc3_.spriteSourceSize.x;
            _loc4_.offY = _loc3_.spriteSourceSize.y;
            param1.push(_loc4_);
         }
         param1.sort(this.sortOnSortID);
      }
      
      protected function sortOnSortID(param1:Object, param2:Object) : int
      {
         if(param1.sortID > param2.sortID)
         {
            return 1;
         }
         if(param1.sortID < param2.sortID)
         {
            return -1;
         }
         return 0;
      }
      
      override public function convertClass(param1:Class, param2:Vector.<ClipColor> = null, param3:uint = 0, param4:Boolean = false) : void
      {
         _colorData = param2;
         this.debugColor = param3;
         this.hasSubLayer = param4;
         _cacheId = getQualifiedClassName(sourceClass);
         var _loc5_:BitmapData = new sourceClass();
         _framesStrip = this.convertTexturePackerContainer(_loc5_);
      }
      
      protected function convertTexturePackerContainer(param1:BitmapData) : FrameStrip
      {
         var _loc3_:Object = null;
         var _loc2_:int = 0;
         while(_loc2_ < this.animData.length)
         {
            _loc3_ = this.animData[_loc2_] as Object;
            _framesStrip.addFrame(this.renderSingleTile(param1,_loc3_));
            _loc2_++;
         }
         return _framesStrip;
      }
      
      protected function renderSingleTile(param1:BitmapData, param2:Object) : FlattenedImage
      {
         var _loc3_:Rectangle = null;
         var _loc4_:Point = null;
         var _loc6_:FlattenedImage = null;
         _loc3_ = new Rectangle();
         _loc3_.x = param2.x;
         _loc3_.y = param2.y;
         _loc3_.width = param2.w;
         _loc3_.height = param2.h;
         _loc4_ = new Point();
         _loc4_.x = param2.offX;
         _loc4_.y = param2.offY;
         var _loc5_:Rectangle = new Rectangle();
         _loc5_.width = Math.max(_loc5_.width,_loc3_.width + _loc4_.x);
         _loc5_.height = Math.max(_loc5_.height,_loc3_.height + _loc4_.y);
         addToClipBounds(_loc5_);
         _loc6_ = new FlattenedImage(_loc3_.width * scaleFactor,_loc3_.height * scaleFactor,0 - Math.floor(_loc4_.x * scaleFactor),0 - Math.floor(_loc4_.y * scaleFactor),debugColor);
         _loc6_.copyPixels(param1,_loc3_,new Point());
         delete param2.sortID;
         return _loc6_;
      }
      
      public function get sourceSizeW() : int
      {
         return this._sourceSizeW;
      }
      
      public function get sourceSizeH() : int
      {
         return this._sourceSizeH;
      }
   }
}

