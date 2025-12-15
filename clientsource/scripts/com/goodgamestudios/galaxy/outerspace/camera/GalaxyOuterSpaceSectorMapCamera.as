package com.goodgamestudios.galaxy.outerspace.camera
{
   import com.goodgamestudios.galaxy.constants.Constants_Outerspace;
   import com.goodgamestudios.galaxy.constants.shared.SharedOuterspace;
   import com.goodgamestudios.galaxy.outerspace.helper.OuterSpaceSectorHelper;
   import com.goodgamestudios.galaxy.outerspace.map.GalaxyOuterSpaceSectorMap;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class GalaxyOuterSpaceSectorMapCamera implements IOuterSpaceMapCamera
   {
      
      protected var _dragBounds:Rectangle;
      
      protected var _sectorViewport:Rectangle = new Rectangle(0,0,0,0);
      
      protected var _oldSectorViewport:Rectangle = new Rectangle(0,0,0,0);
      
      protected var outerSpaceSectorMap:GalaxyOuterSpaceSectorMap;
      
      public function GalaxyOuterSpaceSectorMapCamera(param1:GalaxyOuterSpaceSectorMap)
      {
         super();
         this.outerSpaceSectorMap = param1;
         this.calcDragbounds();
      }
      
      public function initViewport(param1:Point) : void
      {
         this.centerObject(param1);
      }
      
      public function updateViewport() : void
      {
         this.viewport = this.getSectorViewportByStageSize();
         this.checkViewportChange();
      }
      
      private function getSectorViewportByStageSize() : Rectangle
      {
         return this.getViewport(new Point(-this.outerSpaceSectorMap.mapLayer.x,-this.outerSpaceSectorMap.mapLayer.y));
      }
      
      public function jumpToSector(param1:Point) : void
      {
         this.centerSector(param1);
      }
      
      private function centerSector(param1:Point) : void
      {
         var _loc2_:Point = new Point(param1.x * Constants_Outerspace.POSITION_TILE_SIZE_X,param1.y * Constants_Outerspace.POSITION_TILE_SIZE_Y);
         this.centerObject(_loc2_);
      }
      
      public function centerObject(param1:Point) : void
      {
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc2_:Point = OuterSpaceSectorHelper.serverPosToPixelPos(param1);
         this.viewport = this.getViewport(_loc2_);
         _loc3_ = this.outerSpaceSectorMap.mapLayer.stage.stageWidth * 0.5;
         _loc4_ = this.outerSpaceSectorMap.mapLayer.stage.stageHeight * 0.5;
         _loc5_ = param1.x * -1 * Constants_Outerspace.POSITION_TILE_SIZE_X;
         _loc6_ = param1.y * -1 * Constants_Outerspace.POSITION_TILE_SIZE_Y;
         _loc5_ += _loc3_;
         _loc6_ += _loc4_;
         this.centerPixelPos(new Point(_loc5_,_loc6_));
      }
      
      public function get viewport() : Rectangle
      {
         return this._sectorViewport;
      }
      
      public function set viewport(param1:Rectangle) : void
      {
         this._oldSectorViewport = this._sectorViewport;
         this._sectorViewport = param1;
      }
      
      private function getViewport(param1:Point) : Rectangle
      {
         var _loc2_:int = this.outerSpaceSectorMap.mapLayer.stage.stageWidth;
         var _loc3_:int = this.outerSpaceSectorMap.mapLayer.stage.stageHeight;
         var _loc4_:Number = Math.floor((param1.x - _loc2_) / Constants_Outerspace.SECTOR_SIZE_X) * Constants_Outerspace.SECTOR_SIZE_X;
         var _loc5_:Number = Math.floor((param1.y - _loc3_) / Constants_Outerspace.SECTOR_SIZE_Y) * Constants_Outerspace.SECTOR_SIZE_Y;
         var _loc6_:Number = Math.min(_loc4_,param1.x);
         var _loc7_:Number = Math.min(_loc5_,param1.y);
         var _loc8_:Number = param1.x + Math.ceil(_loc2_ / Constants_Outerspace.SECTOR_SIZE_X) * Constants_Outerspace.SECTOR_SIZE_X;
         var _loc9_:Number = param1.y + Math.ceil(_loc3_ / Constants_Outerspace.SECTOR_SIZE_Y) * Constants_Outerspace.SECTOR_SIZE_Y;
         var _loc10_:Number = (_loc8_ - _loc4_) / Constants_Outerspace.SECTOR_SIZE_X;
         var _loc11_:Number = (_loc9_ - _loc5_) / Constants_Outerspace.SECTOR_SIZE_Y;
         return new Rectangle(_loc6_,_loc7_,Math.ceil(_loc10_),Math.ceil(_loc11_));
      }
      
      private function centerPixelPos(param1:Point) : void
      {
         this.outerSpaceSectorMap.mapLayer.x = param1.x;
         this.outerSpaceSectorMap.mapLayer.y = param1.y;
         this.pushToBounds();
         this.outerSpaceSectorMap.onChangeViewport();
      }
      
      public function checkViewportChange() : void
      {
         if(!this._sectorViewport.equals(this._oldSectorViewport))
         {
            this.outerSpaceSectorMap.onChangeViewport();
         }
      }
      
      public function calcDragbounds() : void
      {
         var _loc1_:Number = -SharedOuterspace.GALAXY_SIZE_X * Constants_Outerspace.POSITION_TILE_SIZE_X + this.outerSpaceSectorMap.mapLayer.stage.stageWidth;
         var _loc2_:Number = -SharedOuterspace.GALAXY_SIZE_Y * Constants_Outerspace.POSITION_TILE_SIZE_Y + this.outerSpaceSectorMap.mapLayer.stage.stageHeight;
         var _loc3_:Number = SharedOuterspace.GALAXY_SIZE_X * Constants_Outerspace.POSITION_TILE_SIZE_X - this.outerSpaceSectorMap.mapLayer.stage.stageWidth;
         var _loc4_:Number = SharedOuterspace.GALAXY_SIZE_Y * Constants_Outerspace.POSITION_TILE_SIZE_Y - this.outerSpaceSectorMap.mapLayer.stage.stageHeight;
         this.dragBounds = new Rectangle(_loc1_,_loc2_,_loc3_,_loc4_);
      }
      
      public function pushToBounds() : void
      {
         if(this.outerSpaceSectorMap.mapLayer.y >= 0)
         {
            this.outerSpaceSectorMap.mapLayer.y = 0;
         }
         if(this.outerSpaceSectorMap.mapLayer.y < this.dragBounds.y)
         {
            this.outerSpaceSectorMap.mapLayer.y = this.dragBounds.y;
         }
         if(this.outerSpaceSectorMap.mapLayer.x >= 0)
         {
            this.outerSpaceSectorMap.mapLayer.x = 0;
         }
         if(this.outerSpaceSectorMap.mapLayer.x < this.dragBounds.x)
         {
            this.outerSpaceSectorMap.mapLayer.x = this.dragBounds.x;
         }
      }
      
      public function get dragBounds() : Rectangle
      {
         return this._dragBounds;
      }
      
      public function set dragBounds(param1:Rectangle) : void
      {
         this._dragBounds = param1;
      }
      
      public function getCenteredMapPosition() : Point
      {
         var _loc1_:int = -(this.outerSpaceSectorMap.mapLayer.x - this.outerSpaceSectorMap.mapLayer.stage.stageWidth * 0.5) / Constants_Outerspace.POSITION_TILE_SIZE_X;
         var _loc2_:int = -(this.outerSpaceSectorMap.mapLayer.y - this.outerSpaceSectorMap.mapLayer.stage.stageHeight * 0.5) / Constants_Outerspace.POSITION_TILE_SIZE_Y;
         return new Point(_loc1_,_loc2_);
      }
   }
}

