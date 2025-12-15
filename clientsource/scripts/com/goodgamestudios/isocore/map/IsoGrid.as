package com.goodgamestudios.isocore.map
{
   import com.goodgamestudios.isocore.vo.LevelVO;
   import com.goodgamestudios.isocore.vo.ground.BasicGroundVO;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class IsoGrid
   {
      
      private var _tileSize:Point;
      
      private var _levelData:LevelVO;
      
      private var _gridRect:Rectangle;
      
      private var _buildingGroundRects:Vector.<Rectangle>;
      
      private var _leftBorderInPixel:int;
      
      private var _rightBorderInPixel:int;
      
      private var _topBorderInPixel:int;
      
      private var _bottomBorderInPixel:int;
      
      public function IsoGrid(param1:Point, param2:LevelVO)
      {
         super();
         this._tileSize = param1;
         this._levelData = param2;
      }
      
      public function updateGrid() : void
      {
         this.calcGridSize();
         this._leftBorderInPixel = this.calcLeftBorderInPixel();
         this._rightBorderInPixel = this.calcRightBorderInPixel();
         this._topBorderInPixel = this.calcTopBorderInPixel();
         this._bottomBorderInPixel = this.calcBottomBorderInPixel();
      }
      
      public function calcGridSize() : void
      {
         var _loc5_:BasicGroundVO = null;
         var _loc1_:int = int.MIN_VALUE;
         var _loc2_:int = int.MIN_VALUE;
         var _loc3_:int = int.MAX_VALUE;
         var _loc4_:int = int.MAX_VALUE;
         this._buildingGroundRects = new Vector.<Rectangle>();
         for each(_loc5_ in this._levelData.buildingGround)
         {
            if(_loc5_.x < _loc3_)
            {
               _loc3_ = _loc5_.x;
            }
            if(_loc5_.y < _loc4_)
            {
               _loc4_ = _loc5_.y;
            }
            if(_loc5_.x2 > _loc1_)
            {
               _loc1_ = _loc5_.x2;
            }
            if(_loc5_.y2 > _loc2_)
            {
               _loc2_ = _loc5_.y2;
            }
            this._buildingGroundRects.push(_loc5_.getBoundsRect());
         }
         this._gridRect = new Rectangle(_loc3_,_loc4_,_loc1_ - _loc3_,_loc2_ - _loc4_);
      }
      
      public function getTopLeftGridPoint() : Point
      {
         return new Point(this._gridRect.x,this._gridRect.y);
      }
      
      public function getBottomRightGridPoint() : Point
      {
         return this._gridRect.bottomRight;
      }
      
      public function gridPosToPixelPos(param1:Point) : Point
      {
         return new Point((param1.x - param1.y) * this.tileW,(param1.x + param1.y) * this.tileW / 2);
      }
      
      public function gridPosCenterToPixelPos(param1:Point) : Point
      {
         return new Point((param1.x - param1.y) * this.tileW + this.tileW,(param1.x + param1.y) * this.tileW / 2 + this.tileW / 2);
      }
      
      public function pixelPosToIsoPixelPos(param1:Point, param2:int) : Point
      {
         var _loc3_:Point = new Point(param1.x - param1.y,(param1.x + param1.y) / 2);
         _loc3_.y += param2;
         return _loc3_;
      }
      
      public function pixelPosToGridPos(param1:Point) : Point
      {
         var _loc2_:Number = (2 * param1.y - param1.x) / 2;
         var _loc3_:Number = param1.x + _loc2_;
         _loc2_ = Math.round(_loc2_ / this.tileW);
         _loc3_ = Math.round(_loc3_ / this.tileW) - 1;
         return new Point(_loc3_,_loc2_);
      }
      
      protected function calcLeftBorderInPixel() : int
      {
         var _loc2_:Point = null;
         var _loc3_:BasicGroundVO = null;
         var _loc1_:int = 0;
         for each(_loc3_ in this._levelData.buildingGround)
         {
            _loc2_ = this.gridPosToPixelPos(new Point(_loc3_.x,_loc3_.y2));
            if(_loc2_.x < _loc1_)
            {
               _loc1_ = _loc2_.x;
            }
         }
         return _loc1_ + this.tileW;
      }
      
      protected function calcRightBorderInPixel() : int
      {
         var _loc2_:Point = null;
         var _loc3_:BasicGroundVO = null;
         var _loc1_:int = 0;
         for each(_loc3_ in this._levelData.buildingGround)
         {
            _loc2_ = this.gridPosToPixelPos(new Point(_loc3_.x2,_loc3_.y));
            if(_loc2_.x > _loc1_)
            {
               _loc1_ = _loc2_.x;
            }
         }
         return _loc1_ + this.tileW;
      }
      
      protected function calcTopBorderInPixel() : int
      {
         var _loc2_:Point = null;
         var _loc3_:BasicGroundVO = null;
         var _loc1_:int = int.MAX_VALUE;
         for each(_loc3_ in this._levelData.buildingGround)
         {
            _loc2_ = this.gridPosToPixelPos(new Point(_loc3_.x,_loc3_.y));
            if(_loc2_.y < _loc1_)
            {
               _loc1_ = _loc2_.y;
            }
         }
         return _loc1_;
      }
      
      protected function calcBottomBorderInPixel() : int
      {
         var _loc2_:Point = null;
         var _loc3_:BasicGroundVO = null;
         var _loc1_:int = 0;
         for each(_loc3_ in this._levelData.buildingGround)
         {
            _loc2_ = this.gridPosToPixelPos(new Point(_loc3_.x2,_loc3_.y2));
            if(_loc2_.y > _loc1_)
            {
               _loc1_ = _loc2_.y;
            }
         }
         return _loc1_;
      }
      
      public function isPointOnGrid(param1:Point) : Boolean
      {
         if(this._gridRect.containsPoint(param1))
         {
            return true;
         }
         return false;
      }
      
      public function isPointOnBuildingGround(param1:Point) : Boolean
      {
         var _loc2_:Rectangle = null;
         for each(_loc2_ in this._buildingGroundRects)
         {
            if(_loc2_.containsPoint(param1))
            {
               return true;
            }
         }
         return false;
      }
      
      public function isPointOnBuildingGoundArray(param1:Point) : Boolean
      {
         var _loc2_:Rectangle = null;
         for each(_loc2_ in this._buildingGroundRects)
         {
            if(_loc2_.containsPoint(param1))
            {
               return true;
            }
         }
         return false;
      }
      
      public function isXYOnBuildingGound(param1:int, param2:int) : Boolean
      {
         var _loc3_:Rectangle = null;
         for each(_loc3_ in this._buildingGroundRects)
         {
            if(_loc3_.contains(param1,param2))
            {
               return true;
            }
         }
         return false;
      }
      
      public function getDepthByXY(param1:Point) : int
      {
         var _loc2_:int = param1.x + param1.y;
         return _loc2_ * (_loc2_ + 1) / 2 + param1.x;
      }
      
      public function getPosOnBorder(param1:Point) : Point
      {
         return null;
      }
      
      private function getBuildingGroundDirX(param1:Point) : int
      {
         var _loc2_:int = int.MIN_VALUE;
         var _loc3_:int = int.MAX_VALUE;
         var _loc4_:int = this._gridRect.left;
         while(_loc4_ < this._gridRect.right)
         {
            if(this.isPointOnBuildingGoundArray(new Point(_loc4_,param1.y)))
            {
               if(_loc4_ <= param1.x)
               {
                  _loc2_ = _loc4_;
               }
               else if(_loc4_ > param1.x)
               {
                  _loc3_ = _loc4_;
                  break;
               }
            }
            _loc4_++;
         }
         _loc2_ -= param1.x;
         _loc3_ -= param1.x;
         if(Math.abs(_loc2_) < _loc3_)
         {
            return _loc2_;
         }
         if(_loc3_ == int.MAX_VALUE - param1.x)
         {
            _loc3_ = 0;
         }
         return _loc3_;
      }
      
      private function getBuildingGroundDirY(param1:Point) : int
      {
         var _loc2_:int = int.MIN_VALUE;
         var _loc3_:int = int.MAX_VALUE;
         var _loc4_:int = this._gridRect.top;
         while(_loc4_ < this._gridRect.bottom)
         {
            if(this.isPointOnBuildingGoundArray(new Point(param1.x,_loc4_)))
            {
               if(_loc4_ <= param1.y)
               {
                  _loc2_ = _loc4_;
               }
               else if(_loc4_ > param1.y)
               {
                  _loc3_ = _loc4_;
                  break;
               }
            }
            _loc4_++;
         }
         _loc2_ -= param1.y;
         _loc3_ -= param1.y;
         if(Math.abs(_loc2_) < _loc3_)
         {
            return _loc2_;
         }
         if(_loc3_ == int.MAX_VALUE - param1.y)
         {
            _loc3_ = 0;
         }
         return _loc3_;
      }
      
      public function getNextPosOnMap(param1:Point, param2:Rectangle, param3:Point) : Point
      {
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc4_:Point = this.pixelPosToGridPos(param1);
         _loc4_ = _loc4_.add(param3);
         var _loc5_:Point = _loc4_.clone();
         if(!this.isPointOnBuildingGoundArray(_loc4_))
         {
            _loc7_ = this.getBuildingGroundDirY(_loc4_);
            _loc5_.y = _loc4_.y + _loc7_;
            if(_loc7_ < 0)
            {
               _loc5_.y -= param2.height - 1;
            }
            _loc6_ = this.getBuildingGroundDirX(_loc5_);
            _loc5_.x = _loc4_.x + _loc6_;
            if(_loc6_ < 0)
            {
               _loc5_.x -= param2.width - 1;
            }
         }
         else if(!this.isPointOnBuildingGoundArray(new Point(_loc4_.x,_loc4_.y + param2.height - 1)))
         {
            _loc7_ = this.getBuildingGroundDirY(new Point(_loc4_.x,_loc4_.y + param2.height - 1));
            _loc5_.y = _loc4_.y + _loc7_;
         }
         else if(!this.isPointOnBuildingGoundArray(new Point(_loc4_.x + param2.width - 1,_loc5_.y)))
         {
            _loc6_ = this.getBuildingGroundDirX(new Point(_loc4_.x + param2.width - 1,_loc5_.y));
            _loc5_.x += _loc6_;
         }
         return _loc5_;
      }
      
      public function get tileH() : int
      {
         return this._tileSize.y;
      }
      
      public function get tileW() : int
      {
         return this._tileSize.x / 2;
      }
      
      public function get tileSize() : Point
      {
         return this._tileSize;
      }
      
      public function set tileSize(param1:Point) : void
      {
         this._tileSize = param1;
      }
      
      public function get leftBorderInPixel() : int
      {
         return this._leftBorderInPixel;
      }
      
      public function get rightBorderInPixel() : int
      {
         return this._rightBorderInPixel;
      }
      
      public function get topBorderInPixel() : int
      {
         return this._topBorderInPixel;
      }
      
      public function get bottomBorderInPixel() : int
      {
         return this._bottomBorderInPixel;
      }
      
      public function get gridRect() : Rectangle
      {
         return this._gridRect;
      }
      
      public function get buildingGroundRects() : Vector.<Rectangle>
      {
         return this._buildingGroundRects;
      }
      
      public function destroy() : void
      {
         this._tileSize = null;
         if(this._levelData)
         {
            this._levelData.destroy();
            this._levelData = null;
         }
         this._gridRect = null;
         if(this._buildingGroundRects)
         {
            while(this._buildingGroundRects.length > 0)
            {
               this._buildingGroundRects.pop();
            }
            this._buildingGroundRects = null;
         }
      }
   }
}

