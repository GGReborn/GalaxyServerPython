package com.goodgamestudios.pathfinding
{
   public interface IPathfindingGoalCondition
   {
      
      function isSatisfied(param1:int, param2:int) : Boolean;
      
      function isUnreachable(param1:PathfindingGraph) : Boolean;
   }
}

