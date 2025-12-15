package com.goodgamestudios.galaxy.outerspace.collection
{
   import com.goodgamestudios.galaxy.outerspace.objects.VisualOuterSpaceElement;
   import flash.display.Sprite;
   
   public interface IOuterSpaceLayerCollection
   {
      
      function init(param1:Sprite) : void;
      
      function getLayerForObject(param1:VisualOuterSpaceElement) : Sprite;
   }
}

