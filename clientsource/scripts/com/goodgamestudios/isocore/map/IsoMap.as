package com.goodgamestudios.isocore.map
{
   import com.goodgamestudios.isocore.IIsoWorld;
   import com.goodgamestudios.isocore.objects.IsoObject;
   import com.goodgamestudios.isocore.vo.ground.BasicGroundVO;
   import com.goodgamestudios.math.ArrayShuffle;
   import com.goodgamestudios.math.Random;
   import flash.display.Sprite;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class IsoMap
   {
      
      protected var _world:IIsoWorld;
      
      protected var _grid:IsoGrid;
      
      protected var _collisionMap:CollisionMap;
      
      protected var _walkMap:CollisionMap;
      
      protected var _floorTilesVO:Array;
      
      private var _floorTilesVE:Array;
      
      public var npcArray:Array;
      
      public var otherPlayerArray:Array;
      
      protected var buildingGroundAreasAlpha:Number = 0.5;
      
      protected var buildingGroundAreasColor:uint = 16711680;
      
      public function IsoMap(param1:IIsoWorld)
      {
         super();
         this._world = param1;
      }
      
      public function init(param1:Point) : void
      {
         this._grid = new IsoGrid(param1,this.world.levelData);
         this._collisionMap = new CollisionMap(this._grid);
         this._walkMap = new CollisionMap(this._grid);
      }
      
      public function updateBuildingGround() : void
      {
         this._grid.updateGrid();
         this._collisionMap.generateBuildingGroundMap();
         this._collisionMap.generateMap();
         this._walkMap.generateBuildingGroundMap();
         this._walkMap.generateMap();
         this.drawBuildingGroundAreas();
      }
      
      public function updateCollisionMap() : void
      {
         var _loc1_:IsoObject = null;
         this._collisionMap.generateMap();
         this._walkMap.generateMap();
         for each(_loc1_ in this.world.objectCollection.isoObjects)
         {
            if(!_loc1_.isWalkable)
            {
               this._collisionMap.setAreaBlocked(_loc1_.isoGridPos,_loc1_.getBlockedPoints());
            }
            if(!_loc1_.isWalkable && Boolean(_loc1_.isoGridPos))
            {
               this._walkMap.setAreaBlocked(_loc1_.isoGridPos,_loc1_.getWalkPoints());
            }
         }
      }
      
      public function drawBuildingGroundAreas() : void
      {
         var _loc2_:BasicGroundVO = null;
         var _loc3_:Point = null;
         while(this.world.layerCollection.floorTileLayer.numChildren > 0)
         {
            this.world.layerCollection.floorTileLayer.removeChildAt(0);
         }
         var _loc1_:Sprite = new Sprite();
         for each(_loc2_ in this.world.levelData.buildingGround)
         {
            _loc1_.graphics.beginFill(this.buildingGroundAreasColor,this.buildingGroundAreasAlpha);
            _loc1_.graphics.lineStyle(5,0,this.buildingGroundAreasAlpha);
            _loc3_ = this._grid.gridPosToPixelPos(new Point(_loc2_.x,_loc2_.y));
            _loc1_.graphics.moveTo(_loc3_.x,_loc3_.y);
            _loc3_ = this._grid.gridPosToPixelPos(new Point(_loc2_.x2,_loc2_.y));
            _loc1_.graphics.lineTo(_loc3_.x,_loc3_.y);
            _loc3_ = this._grid.gridPosToPixelPos(new Point(_loc2_.x2,_loc2_.y2));
            _loc1_.graphics.lineTo(_loc3_.x,_loc3_.y);
            _loc3_ = this._grid.gridPosToPixelPos(new Point(_loc2_.x,_loc2_.y2));
            _loc1_.graphics.lineTo(_loc3_.x,_loc3_.y);
            _loc3_ = this._grid.gridPosToPixelPos(new Point(_loc2_.x,_loc2_.y));
            _loc1_.graphics.moveTo(_loc3_.x,_loc3_.y);
            _loc1_.graphics.endFill();
         }
         this.world.layerCollection.floorTileLayer.addChild(_loc1_);
         _loc1_.x = this._grid.tileW;
      }
      
      protected function removeMap() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         while(_loc1_ < this._floorTilesVE.length)
         {
            _loc2_ = 0;
            while(_loc2_ < this._floorTilesVE[_loc1_].length)
            {
               this.world.removeVisualElement(this._floorTilesVE[_loc1_][_loc2_].tileTexture);
               this._floorTilesVE[_loc1_][_loc2_] = null;
               _loc2_++;
            }
            _loc1_++;
         }
      }
      
      public function isOnMap(param1:Point) : Boolean
      {
         return this.collisionMap.isPointOnBuildingGround(param1);
      }
      
      public function getRandomFreeTile(param1:CollisionMap = null) : Point
      {
         var _loc4_:Rectangle = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         if(!param1)
         {
            param1 = this.walkMap;
         }
         var _loc2_:Array = [];
         var _loc3_:Array = [];
         for each(_loc4_ in this.grid.buildingGroundRects)
         {
            _loc3_.push(_loc4_);
         }
         _loc3_ = ArrayShuffle.shuffle(_loc3_);
         for each(_loc4_ in _loc3_)
         {
            _loc5_ = _loc4_.x;
            _loc6_ = _loc4_.y;
            _loc7_ = _loc4_.x + _loc4_.width;
            _loc8_ = _loc4_.y + _loc4_.height;
            _loc9_ = Random.integer(_loc6_,_loc8_);
            _loc10_ = 0;
            while(_loc10_ < _loc4_.height)
            {
               _loc11_ = _loc10_ + _loc9_;
               if(_loc11_ > _loc8_)
               {
                  _loc11_ = _loc8_ - _loc10_;
               }
               _loc12_ = _loc5_;
               while(_loc12_ < _loc7_)
               {
                  if(param1.isWalkableRealPos(_loc12_,_loc11_))
                  {
                     _loc2_.push(new Point(_loc12_,_loc11_));
                  }
                  _loc12_++;
               }
               if(_loc2_.length > 0)
               {
                  return _loc2_[Random.integer(0,_loc2_.length)];
               }
               _loc10_++;
            }
         }
         return null;
      }
      
      public function isOnPlayMap(param1:Point) : Boolean
      {
         return false;
      }
      
      public function get floorTilesVO() : Array
      {
         return this._floorTilesVO;
      }
      
      public function get grid() : IsoGrid
      {
         return this._grid;
      }
      
      public function get world() : IIsoWorld
      {
         return this._world;
      }
      
      public function get collisionMap() : CollisionMap
      {
         return this._collisionMap;
      }
      
      public function get walkMap() : CollisionMap
      {
         return this._walkMap;
      }
      
      public function destroy() : void
      {
         this._world = null;
         if(this._grid)
         {
            this._grid.destroy();
            this._grid = null;
         }
         if(this._collisionMap)
         {
            this._collisionMap.destroy();
            this._collisionMap = null;
         }
         if(this._walkMap)
         {
            this._walkMap.destroy();
            this._walkMap = null;
         }
      }
   }
}

