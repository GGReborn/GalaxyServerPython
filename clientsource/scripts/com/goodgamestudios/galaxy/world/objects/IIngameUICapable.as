package com.goodgamestudios.galaxy.world.objects
{
   import flash.display.DisplayObject;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public interface IIngameUICapable
   {
      
      function get uiBounds() : Rectangle;
      
      function get uiPos() : Point;
      
      function get uiDisp() : DisplayObject;
      
      function get hasRingMenu() : Boolean;
      
      function set hasRingMenu(param1:Boolean) : void;
   }
}

