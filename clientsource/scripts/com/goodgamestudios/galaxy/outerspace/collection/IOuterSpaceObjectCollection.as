package com.goodgamestudios.galaxy.outerspace.collection
{
   import com.goodgamestudios.galaxy.outerspace.objects.VisualOuterSpaceElement;
   
   public interface IOuterSpaceObjectCollection
   {
      
      function addObject(param1:VisualOuterSpaceElement) : void;
      
      function addToObjectArray(param1:VisualOuterSpaceElement) : void;
      
      function removeObject(param1:VisualOuterSpaceElement) : void;
      
      function getOuterSpaceObjectById(param1:int) : VisualOuterSpaceElement;
   }
}

