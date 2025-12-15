package com.goodgamestudios.rendering.cache
{
   import com.goodgamestudios.rendering.GoodgameBitmapEngine;
   import com.goodgamestudios.rendering.clipsource.IClipSource;
   import com.goodgamestudios.rendering.components.ClipColor;
   import flash.utils.Dictionary;
   
   public class ClipCacheController implements ICacheController
   {
      
      private var globalCache:Dictionary = new Dictionary();
      
      private var maxCacheItems:int = 5;
      
      public function ClipCacheController()
      {
         super();
      }
      
      public function getCache(param1:String, param2:Vector.<ClipColor> = null) : IClipSource
      {
         var _loc3_:Vector.<IClipSource> = this.globalCache[param1];
         if(!_loc3_ || _loc3_ && _loc3_.length < 1)
         {
            return null;
         }
         if(param2)
         {
            return this.getClipSourceByColorID(_loc3_,this.getColorIDByColorVector(param2));
         }
         return _loc3_[0];
      }
      
      private function getColorIDByColorVector(param1:Vector.<ClipColor> = null) : String
      {
         var _loc2_:String = null;
         var _loc3_:int = 0;
         if(Boolean(param1) && param1.length > 0)
         {
            _loc2_ = "";
            _loc3_ = 0;
            while(_loc3_ < param1.length)
            {
               _loc2_ += param1[_loc3_].colorID;
               _loc3_++;
            }
            return _loc2_;
         }
         return null;
      }
      
      public function addToCache(param1:String, param2:IClipSource) : void
      {
         var _loc3_:Vector.<IClipSource> = this.globalCache[param1];
         if(!_loc3_)
         {
            this.globalCache[param1] = _loc3_ = new Vector.<IClipSource>();
         }
         if(this.getClipSourceByColorID(_loc3_,param2.colorID) == null)
         {
            if(_loc3_.length >= this.maxCacheItems)
            {
               _loc3_.shift();
            }
            _loc3_.push(param2);
         }
      }
      
      private function getClipSourceByColorID(param1:Vector.<IClipSource>, param2:String) : IClipSource
      {
         var _loc3_:IClipSource = null;
         for each(_loc3_ in param1)
         {
            if(_loc3_.colorID == param2)
            {
               return _loc3_;
            }
         }
         return null;
      }
      
      public function dispose() : void
      {
         var _loc1_:String = null;
         var _loc2_:Vector.<IClipSource> = null;
         var _loc3_:IClipSource = null;
         GoodgameBitmapEngine.bulkLoader.removeAll();
         for(_loc1_ in this.globalCache)
         {
            _loc2_ = this.globalCache[_loc1_] as Vector.<IClipSource>;
            for each(_loc3_ in _loc2_)
            {
               if(_loc3_)
               {
                  _loc3_.destroy();
               }
            }
         }
         this.globalCache = new Dictionary();
      }
   }
}

