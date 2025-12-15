package com.goodgamestudios.galaxy.outerspace.map
{
   import com.goodgamestudios.galaxy.outerspace.camera.IOuterSpaceMapCamera;
   import com.goodgamestudios.galaxy.outerspace.objects.InteractiveOuterSpaceObject;
   import flash.geom.Point;
   
   public interface IOuterSpaceMap
   {
      
      function initMap() : void;
      
      function removeOuterSpaceMap() : void;
      
      function onChangeViewport() : void;
      
      function removeObjectByID(param1:int) : void;
      
      function getObjectVEByXY(param1:Point) : InteractiveOuterSpaceObject;
      
      function onDragWorld() : void;
      
      function get camera() : IOuterSpaceMapCamera;
   }
}

