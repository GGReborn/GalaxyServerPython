package com.goodgamestudios.rendering.clipsource
{
   import com.goodgamestudios.rendering.components.ClipColor;
   import org.osflash.signals.Signal;
   
   public interface IExternalClipSource extends IClipSource
   {
      
      function get isLoaded() : Boolean;
      
      function get clipLoadedAndConverted() : Signal;
      
      function initExternalClipSource(param1:String, param2:String, param3:Vector.<ClipColor> = null, param4:uint = 0, param5:Boolean = false, param6:int = 1) : void;
   }
}

