package com.goodgamestudios.pathfinding
{
   public class PathfindingGoalConditionTargetPoint implements IPathfindingGoalCondition
   {
      
      private var _targetX:int;
      
      private var _targetY:int;
      
      public function PathfindingGoalConditionTargetPoint(param1:int, param2:int)
      {
         super();
         this._targetX = param1;
         this._targetY = param2;
      }
      
      public function isSatisfied(param1:int, param2:int) : Boolean
      {
         return param1 == this._targetX && param2 == this._targetY;
      }
      
      public function isUnreachable(param1:PathfindingGraph) : Boolean
      {
         return !param1.hasNodeAtPosition(this._targetX,this._targetY);
      }
   }
}

