package com.goodgamestudios.rendering.cache
{
   import com.goodgamestudios.rendering.clipsource.IClipSource;
   import com.goodgamestudios.rendering.components.ClipColor;
   
   public interface ICacheController
   {
      
      function getCache(param1:String, param2:Vector.<ClipColor> = null) : IClipSource;
      
      function addToCache(param1:String, param2:IClipSource) : void;
      
      function dispose() : void;
   }
}

