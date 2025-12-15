package com.goodgamestudios.pathfinding
{
   public class PathfindingHeuristicManhattan implements IPathfindingHeuristic
   {
      
      private var _targetX:int;
      
      private var _targetY:int;
      
      public function PathfindingHeuristicManhattan(param1:int, param2:int)
      {
         super();
         this._targetX = param1;
         this._targetY = param2;
      }
      
      public function calculate(param1:PathfindingGraph, param2:int, param3:int) : uint
      {
         return (Math.abs(param2 - this._targetX) + Math.abs(param3 - this._targetY)) * param1.traverseCostStandard;
      }
   }
}

