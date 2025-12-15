package com.goodgamestudios.rendering
{
   import br.com.stimuli.loading.BulkLoader;
   import com.goodgamestudios.rendering.cache.ClipCacheController;
   import com.goodgamestudios.rendering.cache.ICacheController;
   import flash.display.Stage;
   
   public final class GoodgameBitmapEngine
   {
      
      private static var _bulkLoader:BulkLoader;
      
      private static var _itemJsonData:BasicItemJsonData;
      
      private static var _instance:GoodgameBitmapEngine;
      
      private static var _clipFactory:ClipSourceFactory;
      
      private static var _cacheController:ICacheController;
      
      private static var _stage:Stage;
      
      public static var numConnections:int = BulkLoader.DEFAULT_NUM_CONNECTIONS;
      
      private static var _useCacheAsBitmapForDisplayObjects:Boolean = true;
      
      private var _smoothing:Boolean = false;
      
      private var _pixelSnapping:String = "never";
      
      private var _debugShowPlaceholder:Boolean = false;
      
      private var _animationManager:AnimationManager;
      
      public function GoodgameBitmapEngine()
      {
         super();
      }
      
      public static function get bulkLoader() : BulkLoader
      {
         return _bulkLoader;
      }
      
      public static function get instance() : GoodgameBitmapEngine
      {
         if(!_instance)
         {
            _instance = new GoodgameBitmapEngine();
         }
         return _instance;
      }
      
      public static function get clipFactory() : ClipSourceFactory
      {
         if(!_clipFactory)
         {
            return null;
         }
         return _clipFactory;
      }
      
      public static function get cacheController() : ICacheController
      {
         return _cacheController;
      }
      
      public static function get useCacheAsBitmapForDisplayObjects() : Boolean
      {
         return _useCacheAsBitmapForDisplayObjects;
      }
      
      public static function set useCacheAsBitmapForDisplayObjects(param1:Boolean) : void
      {
         _useCacheAsBitmapForDisplayObjects = param1;
      }
      
      public static function get stage() : Stage
      {
         return _stage;
      }
      
      public static function setStageQuality(param1:String) : void
      {
         if(_stage)
         {
            _stage.quality = param1;
         }
      }
      
      public static function get itemJsonData() : BasicItemJsonData
      {
         return _itemJsonData;
      }
      
      public static function set itemJsonData(param1:BasicItemJsonData) : void
      {
         _itemJsonData = param1;
      }
      
      public function get smoothing() : Boolean
      {
         return this._smoothing;
      }
      
      public function set smoothing(param1:Boolean) : void
      {
         this._smoothing = param1;
      }
      
      public function get pixelSnapping() : String
      {
         return this._pixelSnapping;
      }
      
      public function set pixelSnapping(param1:String) : void
      {
         this._pixelSnapping = param1;
      }
      
      public function get debugShowPlaceholder() : Boolean
      {
         return this._debugShowPlaceholder;
      }
      
      public function set debugShowPlaceholder(param1:Boolean) : void
      {
         this._debugShowPlaceholder = param1;
      }
      
      public function get animationManager() : AnimationManager
      {
         if(!this._animationManager)
         {
            return null;
         }
         return this._animationManager;
      }
      
      public function init(param1:Stage, param2:Boolean = false) : void
      {
         _stage = param1;
         _bulkLoader = new BulkLoader("BitmapEngineLoader");
         this._animationManager = new AnimationManager(param1);
         _clipFactory = new ClipSourceFactory(param2);
         _cacheController = new ClipCacheController();
      }
      
      public function initItemAssetsJson(param1:XML) : void
      {
      }
   }
}

