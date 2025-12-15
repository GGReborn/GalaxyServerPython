package com.goodgamestudios.pathfinding
{
   import com.goodgamestudios.ai.pathfinding.IndexedPriorityQueue;
   
   public class Pathfinder
   {
      
      private static const STATE_UNSOLVED:int = 0;
      
      private static const STATE_SOLUTION_FOUND:int = 1;
      
      private static const STATE_NO_SOLUTION_FOUND:int = 2;
      
      private static const NODE_NEW:int = 0;
      
      private static const NODE_OPEN:int = 1;
      
      private static const NODE_CLOSED:int = 2;
      
      private var _graph:PathfindingGraph;
      
      private var _nodeStart:uint;
      
      private var _nodeGoal:uint;
      
      private var _goalcondition:IPathfindingGoalCondition;
      
      private var _heuristic:IPathfindingHeuristic;
      
      private var _state:int = 0;
      
      private var _node_parent:Vector.<uint>;
      
      public function Pathfinder(param1:PathfindingGraph, param2:uint, param3:IPathfindingGoalCondition, param4:IPathfindingHeuristic)
      {
         super();
         this._graph = param1;
         this._nodeStart = param2;
         this._goalcondition = param3;
         this._heuristic = param4;
      }
      
      public function solve() : Boolean
      {
         var _loc2_:Vector.<uint> = null;
         var _loc3_:Vector.<uint> = null;
         var _loc4_:Vector.<uint> = null;
         var _loc5_:Vector.<int> = null;
         var _loc6_:IndexedPriorityQueue = null;
         var _loc7_:uint = 0;
         var _loc8_:Vector.<uint> = null;
         var _loc9_:Vector.<uint> = null;
         var _loc10_:uint = 0;
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         var _loc1_:Boolean = false;
         if(this._nodeStart >= 0 && this._nodeStart < this._graph.nodeCount && !this._goalcondition.isUnreachable(this._graph))
         {
            _loc2_ = new Vector.<uint>(this._graph.nodeCount);
            this._node_parent = new Vector.<uint>(this._graph.nodeCount);
            _loc3_ = new Vector.<uint>(this._graph.nodeCount);
            _loc4_ = new Vector.<uint>(this._graph.nodeCount);
            _loc5_ = new Vector.<int>(this._graph.nodeCount);
            _loc6_ = new IndexedPriorityQueue(_loc5_);
            _loc7_ = this._nodeStart;
            _loc2_[_loc7_] = NODE_OPEN;
            _loc6_.sortInto(_loc7_);
            while(!_loc1_ && _loc6_.length() > 0)
            {
               _loc7_ = uint(_loc6_.pop());
               if(this._goalcondition.isSatisfied(this._graph.getNodeX(_loc7_),this._graph.getNodeY(_loc7_)))
               {
                  this._nodeGoal = _loc7_;
                  _loc1_ = true;
               }
               else
               {
                  _loc8_ = this._graph.getNodeNeighbors(_loc7_);
                  _loc9_ = this._graph.getConnectionCosts(_loc7_);
                  _loc12_ = 0;
                  while(_loc12_ < _loc8_.length)
                  {
                     _loc10_ = _loc8_[_loc12_];
                     if(_loc2_[_loc10_] != NODE_CLOSED)
                     {
                        if(_loc9_ != null)
                        {
                           _loc11_ = int(_loc3_[_loc7_] + _loc9_[_loc12_]);
                        }
                        else
                        {
                           _loc11_ = int(_loc3_[_loc7_] + this._graph.traverseCostStandard);
                        }
                        if(_loc2_[_loc10_] == NODE_NEW)
                        {
                           _loc3_[_loc10_] = _loc11_;
                           _loc4_[_loc10_] = this._heuristic.calculate(this._graph,this._graph.getNodeX(_loc10_),this._graph.getNodeY(_loc10_));
                           _loc5_[_loc10_] = _loc3_[_loc10_] + _loc4_[_loc10_];
                           this._node_parent[_loc10_] = _loc7_;
                           _loc6_.sortInto(_loc10_);
                           _loc2_[_loc10_] = NODE_OPEN;
                        }
                        else if(_loc11_ < _loc3_[_loc10_])
                        {
                           _loc3_[_loc10_] = _loc11_;
                           _loc5_[_loc10_] = _loc11_ + _loc4_[_loc10_];
                           this._node_parent[_loc10_] = _loc7_;
                        }
                     }
                     _loc12_++;
                  }
                  _loc2_[_loc7_] = NODE_CLOSED;
               }
            }
         }
         if(_loc1_)
         {
            this._state = STATE_SOLUTION_FOUND;
         }
         else
         {
            this._state = STATE_NO_SOLUTION_FOUND;
         }
         return _loc1_;
      }
      
      public function getPath() : Vector.<IntPoint>
      {
         var _loc2_:uint = 0;
         var _loc1_:Vector.<IntPoint> = null;
         if(this._state == STATE_SOLUTION_FOUND)
         {
            _loc1_ = new Vector.<IntPoint>();
            _loc2_ = this._nodeGoal;
            while(_loc2_ != this._nodeStart)
            {
               _loc1_.push(new IntPoint(this._graph.getNodeX(_loc2_),this._graph.getNodeY(_loc2_)));
               _loc2_ = this._node_parent[_loc2_];
            }
            _loc1_.push(new IntPoint(this._graph.getNodeX(_loc2_),this._graph.getNodeY(_loc2_)));
         }
         return _loc1_;
      }
      
      public function get solved() : Boolean
      {
         return this._state == STATE_SOLUTION_FOUND;
      }
   }
}

