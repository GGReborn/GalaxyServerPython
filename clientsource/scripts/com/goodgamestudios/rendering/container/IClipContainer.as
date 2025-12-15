package com.goodgamestudios.rendering.container
{
   import com.goodgamestudios.rendering.clip.IGoodgameClip;
   import com.goodgamestudios.rendering.components.ClipSizeComponent;
   import flash.display.DisplayObject;
   import flash.events.IEventDispatcher;
   
   public interface IClipContainer extends IEventDispatcher
   {
      
      function addItem(param1:IGoodgameClip, param2:int = 2147483647) : void;
      
      function removeItem(param1:IGoodgameClip) : void;
      
      function removeAllItems() : void;
      
      function dispose() : void;
      
      function asDisplayObject() : DisplayObject;
      
      function get mouseEnabled() : Boolean;
      
      function set mouseEnabled(param1:Boolean) : void;
      
      function get x() : Number;
      
      function set x(param1:Number) : void;
      
      function get y() : Number;
      
      function set y(param1:Number) : void;
      
      function isHit(param1:int, param2:int) : Boolean;
      
      function set clipSizeComponent(param1:ClipSizeComponent) : void;
      
      function get clipSizeComponent() : ClipSizeComponent;
   }
}

