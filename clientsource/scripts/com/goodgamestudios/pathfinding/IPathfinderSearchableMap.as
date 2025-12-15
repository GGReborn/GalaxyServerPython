package com.goodgamestudios.pathfinding
{
   public interface IPathfinderSearchableMap
   {
      
      function isWalkable(param1:int, param2:int) : Boolean;
      
      function getWidth() : int;
      
      function getHeight() : int;
   }
}

