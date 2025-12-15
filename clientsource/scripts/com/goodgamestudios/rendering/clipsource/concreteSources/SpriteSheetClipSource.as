package com.goodgamestudios.rendering.clipsource.concreteSources
{
   import br.com.stimuli.loading.BulkLoaderLoaderTypes;
   import com.goodgamestudios.assethandling.FrameVO;
   import com.goodgamestudios.assethandling.SpriteSheetVO;
   import com.goodgamestudios.rendering.GoodgameBitmapEngine;
   import com.goodgamestudios.rendering.analyse.ClipLayerInfo;
   import com.goodgamestudios.rendering.clipsource.AbstractClipSource;
   import com.goodgamestudios.rendering.clipsource.FlattenedImage;
   import com.goodgamestudios.rendering.clipsource.IExternalClipSource;
   import com.goodgamestudios.rendering.components.ClipColor;
   import flash.display.BitmapData;
   import flash.events.Event;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.system.LoaderContext;
   import flash.system.Security;
   import flash.system.SecurityDomain;
   import org.osflash.signals.Signal;
   
   public class SpriteSheetClipSource extends AbstractClipSource implements IExternalClipSource
   {
      
      private static var ZERO_POINT:Point = new Point(0,0);
      
      private static var CLIPBOUNDS_RECT:Rectangle = new Rectangle();
      
      private var sheetVO:SpriteSheetVO;
      
      private var sheetBitmapData:BitmapData;
      
      protected var _layerInfo:ClipLayerInfo;
      
      protected var _isLoaded:Boolean = false;
      
      protected var _clipLoadedAndConverted:Signal = new Signal(IExternalClipSource);
      
      public function SpriteSheetClipSource(param1:SpriteSheetVO)
      {
         super();
         this.sheetVO = param1;
         this.loadSheet();
      }
      
      private function loadSheet() : void
      {
         var _loc1_:LoaderContext = new LoaderContext();
         if(Security.sandboxType != Security.LOCAL_TRUSTED)
         {
            _loc1_.securityDomain = SecurityDomain.currentDomain;
         }
         var _loc2_:int = this.sheetVO.jsonURL.lastIndexOf("\\") + 1;
         _loc2_ = Math.max(_loc2_,this.sheetVO.jsonURL.lastIndexOf("/") + 1);
         this.sheetVO.initJSON(GoodgameBitmapEngine.itemJsonData.getJsonById(this.sheetVO.jsonURL.substring(_loc2_,this.sheetVO.jsonURL.length - 5)));
         this.initLayerInfo();
         GoodgameBitmapEngine.bulkLoader.add(this.sheetVO.pngURL,{
            "type":BulkLoaderLoaderTypes.TYPE_AIR_IMAGE,
            "id":this.sheetVO.pngURL,
            "_context":_loc1_
         });
         GoodgameBitmapEngine.bulkLoader.get(this.sheetVO.pngURL).addEventListener(Event.COMPLETE,this.onLoadedPNG);
         GoodgameBitmapEngine.bulkLoader.start();
      }
      
      private function onLoadedPNG(param1:Event) : void
      {
         param1.target.removeEventListener(Event.COMPLETE,this.onLoadedPNG);
         this.sheetBitmapData = GoodgameBitmapEngine.bulkLoader.getBitmapData(this.sheetVO.pngURL,true);
         this.checkForComplete();
      }
      
      private function initLayerInfo() : void
      {
         this._layerInfo = new ClipLayerInfo();
         this._layerInfo.layer = this.sheetVO.layerInfos;
      }
      
      private function checkForComplete() : void
      {
         if(Boolean(this.sheetBitmapData) && this.sheetVO.isFilled)
         {
            this.loadSpriteSheet(this.sheetVO,this.sheetBitmapData);
            _cacheId = this.sheetVO.sheetName;
            this._isLoaded = true;
            this._clipLoadedAndConverted.dispatch(this);
            this._clipLoadedAndConverted.removeAll();
            this._clipLoadedAndConverted = null;
            this.sheetBitmapData.dispose();
            this.sheetBitmapData = null;
         }
      }
      
      private function loadSpriteSheet(param1:SpriteSheetVO, param2:BitmapData) : void
      {
         var _loc4_:FrameVO = null;
         var _loc3_:int = 0;
         while(_loc3_ < param1.frames.length)
         {
            _loc4_ = param1.frames[_loc3_];
            _framesStrip.addFrame(this.generateFlattenedImage(_loc4_,param2));
            _loc3_++;
         }
      }
      
      private function generateFlattenedImage(param1:FrameVO, param2:BitmapData) : FlattenedImage
      {
         CLIPBOUNDS_RECT.x = -param1.registrationPoint.x;
         CLIPBOUNDS_RECT.y = -param1.registrationPoint.y;
         CLIPBOUNDS_RECT.width = param1.posOnSheet.width;
         CLIPBOUNDS_RECT.height = param1.posOnSheet.height;
         addToClipBounds(CLIPBOUNDS_RECT);
         var _loc3_:FlattenedImage = new FlattenedImage(param1.posOnSheet.width,param1.posOnSheet.height,param1.registrationPoint.x,param1.registrationPoint.y,debugColor);
         _loc3_.copyPixels(param2,param1.posOnSheet,ZERO_POINT);
         return _loc3_;
      }
      
      public function get scaleFactor() : Number
      {
         return 1;
      }
      
      public function get layerInfo() : ClipLayerInfo
      {
         return this._layerInfo;
      }
      
      public function get clipLoadedAndConverted() : Signal
      {
         return this._clipLoadedAndConverted;
      }
      
      public function get isLoaded() : Boolean
      {
         return this._isLoaded;
      }
      
      public function convertClass(param1:Class, param2:Vector.<ClipColor> = null, param3:uint = 0, param4:Boolean = false) : void
      {
      }
      
      public function initExternalClipSource(param1:String, param2:String, param3:Vector.<ClipColor> = null, param4:uint = 0, param5:Boolean = false, param6:int = 1) : void
      {
      }
      
      override public function destroy() : void
      {
         if(this.sheetBitmapData)
         {
            this.sheetBitmapData.dispose();
         }
         if(this._clipLoadedAndConverted)
         {
            this._clipLoadedAndConverted.removeAll();
         }
         super.destroy();
      }
   }
}

