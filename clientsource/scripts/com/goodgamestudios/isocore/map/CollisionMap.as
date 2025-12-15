package com.goodgamestudios.isocore.map
{
   import com.goodgamestudios.isocore.vo.CollisionVO;
   import com.goodgamestudios.math.Random;
   import com.goodgamestudios.pathfinding.IPathfinderSearchableMap;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class CollisionMap implements IPathfinderSearchableMap
   {
      
      protected var _grid:IsoGrid;
      
      protected var _buildingGroundMap:Vector.<Vector.<Boolean>>;
      
      protected var _collisionMap:Vector.<Vector.<CollisionVO>>;
      
      protected var _offsetX:int;
      
      protected var _offsetY:int;
      
      public function CollisionMap(param1:IsoGrid)
      {
         super();
         this._grid = param1;
      }
      
      public function generateBuildingGroundMap() : void
      {
         var _loc2_:int = 0;
         this._offsetX = this._grid.getTopLeftGridPoint().x;
         this._offsetY = this._grid.getTopLeftGridPoint().y;
         this._buildingGroundMap = new Vector.<Vector.<Boolean>>();
         var _loc1_:int = 0;
         while(_loc1_ < this._grid.gridRect.height)
         {
            this._buildingGroundMap[_loc1_] = new Vector.<Boolean>();
            _loc2_ = 0;
            while(_loc2_ < this._grid.gridRect.width)
            {
               if(!this._grid.isXYOnBuildingGound(_loc2_ + this._offsetX,_loc1_ + this._offsetY))
               {
                  this._buildingGroundMap[_loc1_][_loc2_] = false;
               }
               else
               {
                  this._buildingGroundMap[_loc1_][_loc2_] = true;
               }
               _loc2_++;
            }
            _loc1_++;
         }
      }
      
      public function generateMap() : void
      {
         var _loc2_:int = 0;
         var _loc3_:CollisionVO = null;
         this._offsetX = this._grid.getTopLeftGridPoint().x;
         this._offsetY = this._grid.getTopLeftGridPoint().y;
         this._collisionMap = new Vector.<Vector.<CollisionVO>>();
         var _loc1_:int = 0;
         while(_loc1_ < this._grid.gridRect.height)
         {
            this._collisionMap[_loc1_] = new Vector.<CollisionVO>();
            _loc2_ = 0;
            while(_loc2_ < this._grid.gridRect.width)
            {
               _loc3_ = new CollisionVO();
               if(!this._buildingGroundMap[_loc1_][_loc2_])
               {
                  _loc3_.walkable = false;
               }
               this._collisionMap[_loc1_][_loc2_] = _loc3_;
               _loc2_++;
            }
            _loc1_++;
         }
      }
      
      public function setPointBlocked(param1:Point) : void
      {
         this.setPoint(param1,false);
      }
      
      public function setPointWalkable(param1:Point) : void
      {
         this.setPoint(param1,true);
      }
      
      private function setPoint(param1:Point, param2:Boolean) : void
      {
         if(this.isPointOnBuildingGround(param1))
         {
            this._collisionMap[param1.y - this._offsetY][param1.x - this._offsetX].walkable = param2;
         }
      }
      
      public function setAreaBlocked(param1:Point, param2:Array) : void
      {
         this.setArea(param1,param2,false);
      }
      
      public function setAreaWalkable(param1:Point, param2:Array) : void
      {
         this.setArea(param1,param2,true);
      }
      
      public function setArea(param1:Point, param2:Array, param3:Boolean) : void
      {
         var _loc5_:int = 0;
         if(!param1 || !param2)
         {
            return;
         }
         var _loc4_:int = 0;
         while(_loc4_ < param2.length)
         {
            _loc5_ = 0;
            while(_loc5_ < param2[0].length)
            {
               if(param3)
               {
                  this.setPoint(new Point(param1.x + _loc5_,param1.y + _loc4_),true);
               }
               else
               {
                  this.setPoint(new Point(param1.x + _loc5_,param1.y + _loc4_),param2[_loc4_][_loc5_]);
               }
               _loc5_++;
            }
            _loc4_++;
         }
      }
      
      public function isAreaFreeOnBuildingground(param1:Rectangle) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:int = param1.y;
         while(_loc2_ < param1.bottom)
         {
            _loc3_ = param1.x;
            while(_loc3_ < param1.right)
            {
               if(!this._grid.isPointOnBuildingGoundArray(new Point(_loc3_,_loc2_)))
               {
                  return false;
               }
               _loc3_++;
            }
            _loc2_++;
         }
         return true;
      }
      
      public function isAreaFree(param1:Rectangle) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:int = param1.y;
         while(_loc2_ < param1.bottom)
         {
            _loc3_ = param1.x;
            while(_loc3_ < param1.right)
            {
               if(!this.isWalkableRealPos(_loc3_,_loc2_))
               {
                  return false;
               }
               _loc3_++;
            }
            _loc2_++;
         }
         return true;
      }
      
      public function isPointOnBuildingGround(param1:Point) : Boolean
      {
         if(this._grid.isPointOnGrid(param1))
         {
            if(this._buildingGroundMap[param1.y - this._offsetY][param1.x - this._offsetX])
            {
               return true;
            }
         }
         return false;
      }
      
      public function getWidth() : int
      {
         return this._collisionMap[0].length;
      }
      
      public function getHeight() : int
      {
         return this._collisionMap.length;
      }
      
      public function traceMap() : void
      {
         var _loc3_:int = 0;
         var _loc1_:Array = [];
         var _loc2_:int = 0;
         while(_loc2_ < this._collisionMap.length)
         {
            _loc1_[_loc2_] = [];
            _loc3_ = 0;
            while(_loc3_ < this._collisionMap[_loc2_].length)
            {
               if(!this._collisionMap[_loc2_][_loc3_].walkable)
               {
                  _loc1_[_loc2_][_loc3_] = "X";
               }
               else
               {
                  _loc1_[_loc2_][_loc3_] = "_";
               }
               _loc3_++;
            }
            _loc2_++;
         }
      }
      
      public function isWalkableByPoint(param1:Point) : Boolean
      {
         if(this._grid.isPointOnGrid(param1))
         {
            return this._collisionMap[param1.y][param1.x].walkable;
         }
         return false;
      }
      
      public function isWalkable(param1:int, param2:int) : Boolean
      {
         if(param1 >= 0 && param1 < this.getWidth() && param2 >= 0 && param2 < this.getHeight())
         {
            return this._collisionMap[param2][param1].walkable;
         }
         return false;
      }
      
      public function isWalkableRealPos(param1:int, param2:int) : Boolean
      {
         if(this._grid.isPointOnGrid(new Point(param1,param2)))
         {
            return this._collisionMap[param2 - this._offsetY][param1 - this._offsetX].walkable;
         }
         return false;
      }
      
      public function isWalkableNE(param1:int, param2:int) : Boolean
      {
         if(param1 > -1 && param2 > -1 && param1 < this.getWidth() && param2 < this.getHeight())
         {
            return this._collisionMap[param2][param1].walkableNE;
         }
         return false;
      }
      
      public function isWalkableSE(param1:int, param2:int) : Boolean
      {
         if(param1 > -1 && param2 > -1 && param1 < this.getWidth() && param2 < this.getHeight())
         {
            return this._collisionMap[param2][param1].walkableSE;
         }
         return false;
      }
      
      public function isWalkableSW(param1:int, param2:int) : Boolean
      {
         if(param1 > -1 && param2 > -1 && param1 < this.getWidth() && param2 < this.getHeight())
         {
            return this._collisionMap[param2][param1].walkableSW;
         }
         return false;
      }
      
      public function isWalkableNW(param1:int, param2:int) : Boolean
      {
         if(param1 > -1 && param2 > -1 && param1 < this.getWidth() && param2 < this.getHeight())
         {
            return this._collisionMap[param2][param1].walkableNW;
         }
         return false;
      }
      
      public function getRandomFreeTile() : Point
      {
         var _loc1_:Point = null;
         var _loc2_:int = 100;
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc1_ = this.getRandomTile();
            if(this.isWalkableByPoint(_loc1_))
            {
               return _loc1_;
            }
            _loc3_++;
         }
         return null;
      }
      
      public function getRandomTile() : Point
      {
         return new Point(Random.integer(0,this.getWidth()),Random.integer(0,this.getHeight()));
      }
      
      public function destroy() : void
      {
         var _loc1_:Vector.<Boolean> = null;
         var _loc2_:Vector.<CollisionVO> = null;
         if(this._buildingGroundMap)
         {
            while(this._buildingGroundMap.length > 0)
            {
               _loc1_ = this._buildingGroundMap.pop() as Vector.<Boolean>;
               while(_loc1_.length > 0)
               {
                  _loc1_.pop();
               }
            }
            this._buildingGroundMap = null;
         }
         if(this._collisionMap)
         {
            while(this._collisionMap.length > 0)
            {
               _loc2_ = this._collisionMap.pop() as Vector.<CollisionVO>;
               while(_loc2_.length > 0)
               {
                  _loc2_.pop();
               }
            }
            this._collisionMap = null;
         }
         this._grid.destroy();
         this._grid = null;
      }
   }
}

