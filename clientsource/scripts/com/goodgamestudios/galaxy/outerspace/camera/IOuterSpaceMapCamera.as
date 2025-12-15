package com.goodgamestudios.galaxy.outerspace.camera
{
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public interface IOuterSpaceMapCamera
   {
      
      function initViewport(param1:Point) : void;
      
      function updateViewport() : void;
      
      function calcDragbounds() : void;
      
      function pushToBounds() : void;
      
      function centerObject(param1:Point) : void;
      
      function checkViewportChange() : void;
      
      function get viewport() : Rectangle;
      
      function set viewport(param1:Rectangle) : void;
      
      function get dragBounds() : Rectangle;
      
      function set dragBounds(param1:Rectangle) : void;
      
      function getCenteredMapPosition() : Point;
   }
}

