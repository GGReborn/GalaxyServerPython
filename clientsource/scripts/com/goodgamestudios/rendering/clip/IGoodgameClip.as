package com.goodgamestudios.rendering.clip
{
   import com.goodgamestudios.rendering.components.ClipSizeComponent;
   import flash.display.DisplayObject;
   import flash.events.IEventDispatcher;
   
   public interface IGoodgameClip extends IEventDispatcher
   {
      
      function updateFrame(param1:int) : void;
      
      function get currentFrame() : uint;
      
      function get filters() : Array;
      
      function set filters(param1:Array) : void;
      
      function get mouseEnabled() : Boolean;
      
      function set mouseEnabled(param1:Boolean) : void;
      
      function asDisplayObject() : DisplayObject;
      
      function set clipSizeComponent(param1:ClipSizeComponent) : void;
      
      function get clipSizeComponent() : ClipSizeComponent;
      
      function get visible() : Boolean;
      
      function set visible(param1:Boolean) : void;
      
      function set isInteractive(param1:Boolean) : void;
      
      function stop() : void;
      
      function play() : void;
      
      function gotoAndStop(param1:int) : void;
      
      function gotoAndPlay(param1:int, param2:int = -1, param3:int = -1) : void;
      
      function get running() : Boolean;
      
      function set targetFps(param1:uint) : void;
      
      function get x() : Number;
      
      function set x(param1:Number) : void;
      
      function get y() : Number;
      
      function set y(param1:Number) : void;
      
      function get scaleX() : Number;
      
      function set scaleX(param1:Number) : void;
      
      function get scaleY() : Number;
      
      function set scaleY(param1:Number) : void;
      
      function get numFrames() : uint;
      
      function dispose() : void;
      
      function get playOnPause() : Boolean;
      
      function set playOnPause(param1:Boolean) : void;
   }
}

