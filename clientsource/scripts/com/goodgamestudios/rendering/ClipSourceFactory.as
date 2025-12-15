package com.goodgamestudios.rendering
{
   import com.goodgamestudios.assethandling.SpriteSheetVO;
   import com.goodgamestudios.rendering.cache.ClipCacheController;
   import com.goodgamestudios.rendering.cache.ICacheController;
   import com.goodgamestudios.rendering.clipsource.IClipSource;
   import com.goodgamestudios.rendering.clipsource.IExternalClipSource;
   import com.goodgamestudios.rendering.clipsource.concreteSources.ContinueLoadingTexturePackerClipSource;
   import com.goodgamestudios.rendering.clipsource.concreteSources.DisplayObjectClipSource;
   import com.goodgamestudios.rendering.clipsource.concreteSources.ExternalDisplayObjectClipSource;
   import com.goodgamestudios.rendering.clipsource.concreteSources.ExternalTexturePackerClipSource;
   import com.goodgamestudios.rendering.clipsource.concreteSources.SpriteSheetClipSource;
   import com.goodgamestudios.rendering.components.ClipColor;
   import flash.utils.getQualifiedClassName;
   
   public class ClipSourceFactory
   {
      
      private var _debugMode:Boolean = false;
      
      private var _cacheController:ICacheController = new ClipCacheController();
      
      public function ClipSourceFactory(param1:Boolean = false, param2:ICacheController = null)
      {
         super();
         this._debugMode = param1;
         if(param2)
         {
            this.cacheController = param2;
         }
      }
      
      public function get cacheController() : ICacheController
      {
         return this._cacheController;
      }
      
      public function set cacheController(param1:ICacheController) : void
      {
         if(this._cacheController)
         {
            this._cacheController.dispose();
         }
         this._cacheController = param1;
      }
      
      public function getClipSource(param1:Class, param2:Class = null, param3:Vector.<ClipColor> = null, param4:Boolean = false) : IClipSource
      {
         var _loc5_:String = getQualifiedClassName(param1);
         var _loc6_:IClipSource = GoodgameBitmapEngine.cacheController.getCache(_loc5_,param3);
         if(!_loc6_)
         {
            if(!param2)
            {
               _loc6_ = new DisplayObjectClipSource();
            }
            else
            {
               _loc6_ = new param2();
            }
            _loc6_.convertClass(param1,param3,this.getNextRandomDebugColor(),param4);
            GoodgameBitmapEngine.cacheController.addToCache(_loc5_,_loc6_);
         }
         return _loc6_;
      }
      
      public function getExternalClipSource(param1:String, param2:String, param3:Vector.<ClipColor> = null, param4:Class = null, param5:Object = null, param6:Boolean = false, param7:int = 1) : IExternalClipSource
      {
         var _loc8_:String = param1;
         var _loc9_:IExternalClipSource = GoodgameBitmapEngine.cacheController.getCache(_loc8_,param3) as IExternalClipSource;
         if(!_loc9_)
         {
            if(!param4)
            {
               _loc9_ = new ExternalDisplayObjectClipSource();
               _loc9_.initExternalClipSource(param1,param2,param3,this.getNextRandomDebugColor(),param6,param7);
            }
            else
            {
               if(param5)
               {
                  _loc9_ = new param4(param5);
               }
               else
               {
                  _loc9_ = new param4();
               }
               _loc9_.initExternalClipSource(param1,param2,param3,this.getNextRandomDebugColor(),param6,param7);
            }
            GoodgameBitmapEngine.cacheController.addToCache(_loc8_,_loc9_);
         }
         return _loc9_;
      }
      
      public function getSpriteSheetSource(param1:SpriteSheetVO) : IExternalClipSource
      {
         var _loc4_:SpriteSheetClipSource = null;
         var _loc2_:String = param1.sheetName;
         var _loc3_:IExternalClipSource = GoodgameBitmapEngine.cacheController.getCache(_loc2_) as IExternalClipSource;
         if(!_loc3_)
         {
            _loc3_ = _loc4_ = new SpriteSheetClipSource(param1);
            GoodgameBitmapEngine.cacheController.addToCache(_loc2_,_loc3_);
         }
         return _loc3_;
      }
      
      public function getExternalTexturePackerClipSource(param1:String, param2:String, param3:int = 1) : IExternalClipSource
      {
         var _loc6_:ExternalTexturePackerClipSource = null;
         var _loc4_:String = param1;
         var _loc5_:IExternalClipSource = GoodgameBitmapEngine.cacheController.getCache("externaltp_" + _loc4_) as IExternalClipSource;
         if(!_loc5_)
         {
            _loc6_ = new ExternalTexturePackerClipSource();
            _loc6_.initExternalClipSource(param1,param2,null,0,false,param3);
            _loc5_ = _loc6_;
            GoodgameBitmapEngine.cacheController.addToCache("externaltp_" + _loc4_,_loc5_);
         }
         return _loc5_;
      }
      
      public function getContinuesLoadedTexturePackerClipSource(param1:String, param2:String, param3:int = 1) : IExternalClipSource
      {
         var _loc6_:ContinueLoadingTexturePackerClipSource = null;
         var _loc4_:String = param1;
         var _loc5_:IExternalClipSource = GoodgameBitmapEngine.cacheController.getCache("externaltp_" + _loc4_) as IExternalClipSource;
         if(!_loc5_)
         {
            _loc6_ = new ContinueLoadingTexturePackerClipSource();
            _loc6_.initExternalClipSource(param1,param2,null,0,false,param3);
            _loc5_ = _loc6_;
            GoodgameBitmapEngine.cacheController.addToCache("externaltp_" + _loc4_,_loc5_);
         }
         return _loc5_;
      }
      
      private function getNextRandomDebugColor() : uint
      {
         if(this._debugMode)
         {
            return uint.MAX_VALUE * Math.random() + 1;
         }
         return 0;
      }
   }
}

