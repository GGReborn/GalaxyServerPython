package com.goodgamestudios.pathfinding
{
   public class PathfindingGoalConditionTargetRectAdjacent implements IPathfindingGoalCondition
   {
      
      private var _target:IntRectangle;
      
      private var _useCorners:Boolean;
      
      public function PathfindingGoalConditionTargetRectAdjacent(param1:IntRectangle, param2:Boolean = false)
      {
         super();
         this._target = param1.clone();
         this._useCorners = param2;
      }
      
      public function isSatisfied(param1:int, param2:int) : Boolean
      {
         if(this._useCorners)
         {
            return (param1 == this._target.left - 1 || param1 == this._target.right) && param2 >= this._target.top - 1 && param2 <= this._target.bottom || (param2 == this._target.top - 1 || param2 == this._target.bottom) && param1 >= this._target.left && param1 < this._target.right;
         }
         return (param1 == this._target.left - 1 || param1 == this._target.right) && param2 >= this._target.top && param2 < this._target.bottom || (param2 == this._target.top - 1 || param2 == this._target.bottom) && param1 >= this._target.left && param1 < this._target.right;
      }
      
      public function isUnreachable(param1:PathfindingGraph) : Boolean
      {
         var _loc2_:int = this._target.left - 1;
         var _loc3_:int = 0;
         _loc3_ = this._target.top;
         while(_loc3_ < this._target.bottom)
         {
            if(param1.hasNodeAtPosition(_loc2_,_loc3_))
            {
               return false;
            }
            _loc3_++;
         }
         _loc2_ = this._target.right;
         _loc3_ = this._target.top;
         while(_loc3_ < this._target.bottom)
         {
            if(param1.hasNodeAtPosition(_loc2_,_loc3_))
            {
               return false;
            }
            _loc3_++;
         }
         _loc3_ = this._target.top - 1;
         _loc2_ = this._target.left;
         while(_loc2_ < this._target.right)
         {
            if(param1.hasNodeAtPosition(_loc2_,_loc3_))
            {
               return false;
            }
            _loc2_++;
         }
         _loc3_ = this._target.bottom;
         _loc2_ = this._target.left;
         while(_loc2_ < this._target.right)
         {
            if(param1.hasNodeAtPosition(_loc2_,_loc3_))
            {
               return false;
            }
            _loc2_++;
         }
         if(this._useCorners)
         {
            if(param1.hasNodeAtPosition(this._target.left - 1,this._target.top - 1) || param1.hasNodeAtPosition(this._target.right,this._target.top - 1) || param1.hasNodeAtPosition(this._target.left - 1,this._target.bottom) || param1.hasNodeAtPosition(this._target.right,this._target.bottom))
            {
               return false;
            }
         }
         return true;
      }
   }
}

