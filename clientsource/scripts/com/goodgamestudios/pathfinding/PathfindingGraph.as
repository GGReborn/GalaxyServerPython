package com.goodgamestudios.pathfinding
{
   public class PathfindingGraph
   {
      
      private static const TRAVERSE_COST_STANDARD:uint = 100;
      
      private static const TRAVERSE_COST_DIAGONAL:uint = 133;
      
      private var _nodeX:Vector.<int>;
      
      private var _nodeY:Vector.<int>;
      
      private var _nodeNeighbors:Vector.<Vector.<uint>>;
      
      private var _nodeConnectionCosts:Vector.<Vector.<uint>>;
      
      private var _useVariedCosts:Boolean;
      
      public function PathfindingGraph(param1:Boolean = false)
      {
         super();
         this._nodeX = new Vector.<int>();
         this._nodeY = new Vector.<int>();
         this._nodeNeighbors = new Vector.<Vector.<uint>>();
         this._useVariedCosts = param1;
         if(this._useVariedCosts)
         {
            this._nodeConnectionCosts = new Vector.<Vector.<uint>>();
         }
      }
      
      public static function generateFromMap(param1:IPathfinderSearchableMap, param2:Boolean = false) : PathfindingGraph
      {
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc3_:int = param1.getWidth();
         var _loc4_:int = param1.getHeight();
         var _loc5_:PathfindingGraph = new PathfindingGraph(param2);
         var _loc6_:Array = new Array(_loc3_);
         var _loc7_:int = 0;
         while(_loc7_ < _loc3_)
         {
            _loc6_[_loc7_] = new Array(_loc4_);
            _loc9_ = 0;
            while(_loc9_ < _loc4_)
            {
               if(param1.isWalkable(_loc7_,_loc9_))
               {
                  _loc6_[_loc7_][_loc9_] = _loc5_.addNode(_loc7_,_loc9_);
               }
               else
               {
                  _loc6_[_loc7_][_loc9_] = -1;
               }
               _loc9_++;
            }
            _loc7_++;
         }
         _loc7_ = 0;
         while(_loc7_ < _loc3_)
         {
            _loc9_ = 0;
            while(_loc9_ < _loc4_)
            {
               _loc8_ = int(_loc6_[_loc7_][_loc9_]);
               if(_loc8_ >= 0)
               {
                  if(_loc7_ > 0 && _loc6_[_loc7_ - 1][_loc9_] >= 0)
                  {
                     _loc5_.addNeighbor(_loc8_,_loc6_[_loc7_ - 1][_loc9_],TRAVERSE_COST_STANDARD);
                  }
                  if(_loc7_ < _loc3_ - 1 && _loc6_[_loc7_ + 1][_loc9_] >= 0)
                  {
                     _loc5_.addNeighbor(_loc8_,_loc6_[_loc7_ + 1][_loc9_],TRAVERSE_COST_STANDARD);
                  }
                  if(_loc9_ > 0 && _loc6_[_loc7_][_loc9_ - 1] >= 0)
                  {
                     _loc5_.addNeighbor(_loc8_,_loc6_[_loc7_][_loc9_ - 1],TRAVERSE_COST_STANDARD);
                  }
                  if(_loc9_ < _loc4_ - 1 && _loc6_[_loc7_][_loc9_ + 1] >= 0)
                  {
                     _loc5_.addNeighbor(_loc8_,_loc6_[_loc7_][_loc9_ + 1],TRAVERSE_COST_STANDARD);
                  }
                  if(param2)
                  {
                     if(_loc7_ > 0 && _loc9_ > 0 && _loc6_[_loc7_ - 1][_loc9_ - 1] >= 0 && _loc6_[_loc7_ - 1][_loc9_] >= 0 && _loc6_[_loc7_][_loc9_ - 1] >= 0)
                     {
                        _loc5_.addNeighbor(_loc8_,_loc6_[_loc7_ - 1][_loc9_ - 1],TRAVERSE_COST_DIAGONAL);
                     }
                     if(_loc7_ < _loc3_ - 1 && _loc9_ > 0 && _loc6_[_loc7_ + 1][_loc9_ - 1] >= 0 && _loc6_[_loc7_ + 1][_loc9_] >= 0 && _loc6_[_loc7_][_loc9_ - 1] >= 0)
                     {
                        _loc5_.addNeighbor(_loc8_,_loc6_[_loc7_ + 1][_loc9_ - 1],TRAVERSE_COST_DIAGONAL);
                     }
                     if(_loc7_ > 0 && _loc9_ < _loc4_ - 1 && _loc6_[_loc7_ - 1][_loc9_ + 1] >= 0 && _loc6_[_loc7_ - 1][_loc9_] >= 0 && _loc6_[_loc7_][_loc9_ + 1] >= 0)
                     {
                        _loc5_.addNeighbor(_loc8_,_loc6_[_loc7_ - 1][_loc9_ + 1],TRAVERSE_COST_DIAGONAL);
                     }
                     if(_loc7_ < _loc3_ - 1 && _loc9_ < _loc4_ - 1 && _loc6_[_loc7_ + 1][_loc9_ + 1] >= 0 && _loc6_[_loc7_ + 1][_loc9_] >= 0 && _loc6_[_loc7_][_loc9_ + 1] >= 0)
                     {
                        _loc5_.addNeighbor(_loc8_,_loc6_[_loc7_ + 1][_loc9_ + 1],TRAVERSE_COST_DIAGONAL);
                     }
                  }
               }
               _loc9_++;
            }
            _loc7_++;
         }
         return _loc5_;
      }
      
      public function get nodeCount() : uint
      {
         return this._nodeX.length;
      }
      
      public function addNode(param1:int, param2:int) : uint
      {
         this._nodeX.push(param1);
         this._nodeY.push(param2);
         this._nodeNeighbors.push(new Vector.<uint>());
         if(this._useVariedCosts)
         {
            this._nodeConnectionCosts.push(new Vector.<uint>());
         }
         return this._nodeX.length - 1;
      }
      
      public function addNeighbor(param1:uint, param2:uint, param3:uint = 133) : void
      {
         this._nodeNeighbors[param1].push(param2);
         if(this._useVariedCosts)
         {
            this._nodeConnectionCosts[param1].push(param3);
         }
      }
      
      public function getNodeX(param1:uint) : int
      {
         return this._nodeX[param1];
      }
      
      public function getNodeY(param1:uint) : int
      {
         return this._nodeY[param1];
      }
      
      public function getNodeNeighbors(param1:uint) : Vector.<uint>
      {
         return this._nodeNeighbors[param1];
      }
      
      public function getConnectionCosts(param1:uint) : Vector.<uint>
      {
         if(this._useVariedCosts)
         {
            return this._nodeConnectionCosts[param1];
         }
         return null;
      }
      
      public function getNodeIndexByPosition(param1:int, param2:int) : int
      {
         var _loc3_:int = 0;
         while(_loc3_ < this.nodeCount)
         {
            if(this._nodeX[_loc3_] == param1 && this._nodeY[_loc3_] == param2)
            {
               return _loc3_;
            }
            _loc3_++;
         }
         return -1;
      }
      
      public function hasNodeAtPosition(param1:int, param2:int) : Boolean
      {
         var _loc3_:int = 0;
         while(_loc3_ < this.nodeCount)
         {
            if(this._nodeX[_loc3_] == param1 && this._nodeY[_loc3_] == param2)
            {
               return true;
            }
            _loc3_++;
         }
         return false;
      }
      
      public function get traverseCostStandard() : uint
      {
         return TRAVERSE_COST_STANDARD;
      }
   }
}

