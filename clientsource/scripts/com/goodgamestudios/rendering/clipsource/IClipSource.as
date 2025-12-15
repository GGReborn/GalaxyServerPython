package com.goodgamestudios.rendering.clipsource
{
   import com.goodgamestudios.rendering.analyse.ClipLayerInfo;
   import com.goodgamestudios.rendering.components.ClipColor;
   import flash.geom.Rectangle;
   
   public interface IClipSource
   {
      
      function get cacheId() : String;
      
      function get frameStrip() : FrameStrip;
      
      function get layerInfo() : ClipLayerInfo;
      
      function convertClass(param1:Class, param2:Vector.<ClipColor> = null, param3:uint = 0, param4:Boolean = false) : void;
      
      function get colorID() : String;
      
      function get clipBounds() : Rectangle;
      
      function get scaleFactor() : Number;
      
      function destroy() : void;
   }
}

