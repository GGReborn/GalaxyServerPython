package com.goodgamestudios.galaxy.view.panels.outerspace.components
{
   import com.goodgamestudios.galaxy.constants.Constants_Outerspace;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.outerspace.vo.IOuterSpaceObjectVO;
   import com.goodgamestudios.galaxy.outerspace.vo.InteractiveOuterSpaceObjectVO;
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   import com.gskinner.motion.GTween;
   import com.gskinner.motion.GTweener;
   import com.gskinner.motion.easing.Quadratic;
   import com.gskinner.motion.easing.Quintic;
   import flash.display.Graphics;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.utils.setTimeout;
   
   public class GalaxyOuterSpaceGridComponent
   {
      
      private static const TILE_X:Number = 14;
      
      private static const TILE_Y:Number = 14;
      
      private var coordsX:Vector.<int>;
      
      private var coordsY:Vector.<int>;
      
      private var _grid:MovieClip;
      
      private var _linesY:Vector.<OuterSpaceGalaxyMapHighlightLine>;
      
      private var _linesX:Vector.<OuterSpaceGalaxyMapHighlightLine>;
      
      private var _cursor:OuterSpaceGalaxyMapCursor = new OuterSpaceGalaxyMapCursor();
      
      private var _cursorLayer:Sprite = new Sprite();
      
      private var _lineLayer:Sprite = new Sprite();
      
      private var _maskLayer:Sprite = new Sprite();
      
      private var _dataLayer:Sprite = new Sprite();
      
      private var _homeSector:Icon_OuterSpaceGalaxyMap_HomeSector = new Icon_OuterSpaceGalaxyMap_HomeSector();
      
      private var _currentSector:Icon_OuterSpaceGalaxyMap_CurrentSector = new Icon_OuterSpaceGalaxyMap_CurrentSector();
      
      private var _friendlySectors:Vector.<Icon_OuterSpaceGalaxyMap_FriendlyAllySector>;
      
      private var _hostileSectors:Vector.<Icon_OuterSpaceGalaxyMap_SectorHostileAlly>;
      
      private var _neutralSectors:Vector.<Icon_OuterSpaceGalaxyMap_SectorMixedAlly>;
      
      private var _mouseLayer:Sprite = new Sprite();
      
      private var _mouseOnMap:Boolean = false;
      
      private var _mouseVisible:Boolean = false;
      
      public function GalaxyOuterSpaceGridComponent(param1:MovieClip)
      {
         super();
         this._grid = param1;
         this.setupCoordsTable();
         this.initLines();
         this.addLayers();
         this.setupMouse();
         this.setupData();
      }
      
      public function addEvents() : void
      {
         this._mouseLayer.addEventListener(MouseEvent.MOUSE_OVER,this.startMapInteraction);
         this._mouseLayer.addEventListener(MouseEvent.MOUSE_OUT,this.stopMapInteraction);
         this._mouseLayer.addEventListener(MouseEvent.MOUSE_MOVE,this.updateMapInteraction);
         this._mouseLayer.addEventListener(MouseEvent.CLICK,this.onJumpToSector);
         GalaxyModel.outerSpaceSectorData.stationListFromServerSignal.add(this.onUpdateList);
         GalaxyModel.outerSpaceSectorData.sectorMapWasMovedSignal.add(this.onSectorMapMove);
      }
      
      public function removeEvents() : void
      {
         this._mouseLayer.removeEventListener(MouseEvent.MOUSE_OVER,this.startMapInteraction);
         this._mouseLayer.removeEventListener(MouseEvent.MOUSE_OUT,this.stopMapInteraction);
         this._mouseLayer.removeEventListener(MouseEvent.MOUSE_MOVE,this.updateMapInteraction);
         this._mouseLayer.removeEventListener(MouseEvent.CLICK,this.onJumpToSector);
         GalaxyModel.outerSpaceSectorData.stationListFromServerSignal.remove(this.onUpdateList);
         GalaxyModel.outerSpaceSectorData.sectorMapWasMovedSignal.remove(this.onSectorMapMove);
      }
      
      private function setupCoordsTable() : void
      {
         this.coordsX = new Vector.<int>();
         this.coordsY = new Vector.<int>();
         var _loc1_:int = 0;
         while(_loc1_ < Constants_Outerspace.SECTOR_CONTAINER_IN_COLUMN + 1)
         {
            this.coordsX.push(_loc1_ * TILE_X);
            _loc1_++;
         }
         var _loc2_:int = 0;
         while(_loc2_ < Constants_Outerspace.SECTOR_CONTAINER_IN_ROW + 1)
         {
            this.coordsY.push(_loc2_ * TILE_Y);
            _loc2_++;
         }
      }
      
      private function initLines() : void
      {
         var _loc4_:OuterSpaceGalaxyMapHighlightLine = null;
         var _loc5_:OuterSpaceGalaxyMapHighlightLine = null;
         this._linesX = new Vector.<OuterSpaceGalaxyMapHighlightLine>();
         var _loc1_:int = 0;
         while(_loc1_ < Constants_Outerspace.SECTOR_CONTAINER_IN_COLUMN)
         {
            _loc4_ = new OuterSpaceGalaxyMapHighlightLine();
            _loc4_.height = Constants_Outerspace.SECTOR_CONTAINER_IN_ROW * TILE_Y;
            _loc4_.width = TILE_X;
            _loc4_.x = _loc1_ * TILE_X;
            _loc4_.y = 0;
            _loc4_.alpha = 0;
            this._linesX.push(_loc4_);
            this._lineLayer.addChild(_loc4_);
            _loc1_++;
         }
         this._linesY = new Vector.<OuterSpaceGalaxyMapHighlightLine>();
         var _loc2_:int = 0;
         while(_loc2_ < Constants_Outerspace.SECTOR_CONTAINER_IN_ROW)
         {
            _loc5_ = new OuterSpaceGalaxyMapHighlightLine();
            _loc5_.height = TILE_Y;
            _loc5_.width = Constants_Outerspace.SECTOR_CONTAINER_IN_COLUMN * TILE_X;
            _loc5_.y = _loc2_ * TILE_Y;
            _loc5_.x = 0;
            _loc5_.alpha = 0;
            this._linesY.push(_loc5_);
            this._lineLayer.addChild(_loc5_);
            _loc2_++;
         }
         var _loc3_:Graphics = this._maskLayer.graphics;
         _loc3_.clear();
         _loc3_.beginFill(16711680,0);
         _loc3_.drawRect(0,0,Constants_Outerspace.SECTOR_CONTAINER_IN_COLUMN * TILE_X,Constants_Outerspace.SECTOR_CONTAINER_IN_ROW * TILE_Y);
         _loc3_.endFill();
      }
      
      private function setupMouse() : void
      {
         var _loc1_:Graphics = this._mouseLayer.graphics;
         _loc1_.clear();
         _loc1_.beginFill(16711680,0);
         _loc1_.drawRect(0,0,Constants_Outerspace.SECTOR_CONTAINER_IN_COLUMN * TILE_X,Constants_Outerspace.SECTOR_CONTAINER_IN_ROW * TILE_Y);
         _loc1_.endFill();
         this._cursorLayer.addChild(this._cursor);
         this._cursor.alpha = 0;
         this._cursor.scaleX = this._cursor.scaleY = 2;
      }
      
      private function addLayers() : void
      {
         this._grid.addChild(this._lineLayer);
         this._grid.addChild(this._maskLayer);
         this._grid.addChild(this._cursorLayer);
         this._grid.addChild(this._dataLayer);
         this._grid.addChild(this._mouseLayer);
         this._lineLayer.mask = this._maskLayer;
         this._lineLayer.mouseChildren = false;
         this._lineLayer.mouseEnabled = false;
         this._maskLayer.mouseChildren = false;
         this._maskLayer.mouseEnabled = false;
         this._dataLayer.mouseChildren = false;
         this._dataLayer.mouseEnabled = false;
         this._cursorLayer.mouseChildren = false;
         this._cursorLayer.mouseEnabled = false;
      }
      
      protected function onJumpToSector(param1:MouseEvent) : void
      {
         var _loc2_:Point = null;
         var _loc4_:InteractiveOuterSpaceObjectVO = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:IOuterSpaceObjectVO = null;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc3_:Point = this.getMapCoordsForMouse(param1.localX,param1.localY);
         for each(_loc7_ in GalaxyModel.userData.stationList.list)
         {
            _loc5_ = _loc7_.x / Constants_Outerspace.SECTOR_CONTAINER_SIZE_X;
            _loc6_ = _loc7_.y / Constants_Outerspace.SECTOR_CONTAINER_SIZE_Y;
            if(_loc3_.x == _loc5_ && _loc3_.y == _loc6_)
            {
               _loc4_ = _loc7_ as InteractiveOuterSpaceObjectVO;
            }
            if(Boolean(_loc4_) && GalaxyModel.userData.stationList.isMainStation(_loc7_.objectID))
            {
               break;
            }
         }
         if(!_loc4_)
         {
            _loc8_ = _loc3_.x * Constants_Outerspace.SECTOR_CONTAINER_SIZE_X + Constants_Outerspace.SECTOR_CONTAINER_SIZE_X * 0.5;
            _loc9_ = _loc3_.y * Constants_Outerspace.SECTOR_CONTAINER_SIZE_Y + Constants_Outerspace.SECTOR_CONTAINER_SIZE_Y * 0.5;
            _loc2_ = new Point(_loc8_,_loc9_);
         }
         else
         {
            _loc2_ = new Point(_loc4_.x,_loc4_.y);
         }
         this._currentSector.x = TILE_X * _loc3_.x + TILE_X * 0.5;
         this._currentSector.y = TILE_Y * _loc3_.y + TILE_Y * 0.5;
         GalaxyModel.outerSpaceSectorData.saveCameraData(_loc2_);
         GalaxyModel.outerSpaceSectorData.centerCurrentStation = false;
         GalaxyModel.outerSpaceSectorData.sectorMapMoveSignal.signal(_loc2_);
      }
      
      public function setupData() : void
      {
         this.onUpdateList();
         var _loc1_:Point = GalaxyLayoutManager.getInstance().outerSpaceSectorScreen.outerSpaceSectorMap.camera.getCenteredMapPosition();
         var _loc2_:Point = Constants_Outerspace.getSectorGridPositionByStationPosition(_loc1_.x,_loc1_.y);
         this._currentSector.x = TILE_X * _loc2_.x + TILE_X * 0.5;
         this._currentSector.y = TILE_Y * _loc2_.y + TILE_Y * 0.5;
      }
      
      private function onSectorMapMove(param1:Array) : void
      {
         var _loc2_:Point = param1[1];
         var _loc3_:Point = Constants_Outerspace.getSectorGridPositionByStationPosition(_loc2_.x,_loc2_.y);
         this._currentSector.x = TILE_X * _loc3_.x + TILE_X * 0.5;
         this._currentSector.y = TILE_Y * _loc3_.y + TILE_Y * 0.5;
      }
      
      private function onUpdateList() : void
      {
         while(this._dataLayer.numChildren > 0)
         {
            this._dataLayer.removeChildAt(0);
         }
         var _loc1_:Point = Constants_Outerspace.getSectorGridPositionByStationPosition(GalaxyModel.userData.stationList.getMainStationVO().x,GalaxyModel.userData.stationList.getMainStationVO().y);
         this._dataLayer.addChild(this._homeSector);
         this._homeSector.x = TILE_X * _loc1_.x + TILE_X * 0.5;
         this._homeSector.y = TILE_Y * _loc1_.y + TILE_Y * 0.5;
         this._dataLayer.addChild(this._currentSector);
      }
      
      protected function updateMapInteraction(param1:MouseEvent) : void
      {
         var _loc2_:Point = null;
         if(this._mouseOnMap)
         {
            _loc2_ = this.getMapCoordsForMouse(param1.localX,param1.localY);
            this.doLineHighlighting(_loc2_);
            this.setCursorToPos(_loc2_);
         }
      }
      
      private function setCursorToPos(param1:Point) : void
      {
         this._cursor.x = param1.x * TILE_X + TILE_X / 2;
         this._cursor.y = param1.y * TILE_X + TILE_X / 2;
         this._cursor.txt_copy_sector.text = Constants_Outerspace.LABELS_X[param1.x] + " " + Constants_Outerspace.LABELS_Y[param1.y];
         if(!this._mouseVisible)
         {
            this.fadeInMouse();
         }
      }
      
      private function doLineHighlighting(param1:Point) : void
      {
         var _loc2_:OuterSpaceGalaxyMapHighlightLine = null;
         var _loc3_:OuterSpaceGalaxyMapHighlightLine = null;
         var _loc4_:OuterSpaceGalaxyMapHighlightLine = null;
         for each(_loc2_ in this._linesX)
         {
            GTweener.removeTweens(_loc2_);
            GTweener.to(_loc2_,0.6,{"alpha":0},{"ease":Quintic.easeOut});
         }
         for each(_loc2_ in this._linesY)
         {
            GTweener.removeTweens(_loc2_);
            GTweener.to(_loc2_,0.6,{"alpha":0},{"ease":Quintic.easeOut});
         }
         _loc3_ = this._linesX[param1.x];
         _loc4_ = this._linesY[param1.y];
         GTweener.removeTweens(_loc3_);
         GTweener.removeTweens(_loc4_);
         GTweener.to(_loc3_,0.1,{"alpha":1},{"ease":Quintic.easeOut});
         GTweener.to(_loc4_,0.1,{"alpha":1},{"ease":Quintic.easeOut});
      }
      
      private function hideAllInteraction() : void
      {
         var _loc1_:OuterSpaceGalaxyMapHighlightLine = null;
         GTweener.removeTweens(this._cursor);
         GTweener.to(this._cursor,0.5,{
            "alpha":0,
            "scaleX":0,
            "scaleY":0
         },{
            "ease":Quintic.easeIn,
            "onComplete":this.resetMouse
         });
         for each(_loc1_ in this._linesX)
         {
            if(GTweener.getTweens(_loc1_).length > 0)
            {
               GTweener.removeTweens(_loc1_);
               GTweener.to(_loc1_,0.4,{"alpha":0},{"ease":Quintic.easeOut});
            }
         }
         for each(_loc1_ in this._linesY)
         {
            if(GTweener.getTweens(_loc1_).length > 0)
            {
               GTweener.removeTweens(_loc1_);
               GTweener.to(_loc1_,0.4,{"alpha":0},{"ease":Quintic.easeOut});
            }
         }
      }
      
      private function fadeInMouse() : void
      {
         GTweener.removeTweens(this._cursor);
         GTweener.to(this._cursor,0.25,{
            "scaleX":1,
            "scaleY":1,
            "alpha":1
         },{"ease":Quadratic.easeIn});
      }
      
      private function resetMouse(param1:GTween) : void
      {
         this._cursor.alpha = 0;
         this._cursor.scaleX = this._cursor.scaleY = 2;
         this._mouseVisible = false;
      }
      
      protected function stopMapInteraction(param1:MouseEvent) : void
      {
         this._mouseOnMap = false;
         this.hideAllInteraction();
      }
      
      protected function startMapInteraction(param1:MouseEvent) : void
      {
         this._mouseOnMap = true;
      }
      
      private function getMapCoordsForMouse(param1:Number, param2:Number) : Point
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         while(_loc5_ < Constants_Outerspace.SECTOR_CONTAINER_IN_COLUMN)
         {
            if(param1 >= this.coordsX[_loc5_] && param1 < this.coordsX[_loc5_ + 1])
            {
               _loc3_ = _loc5_;
               break;
            }
            _loc5_++;
         }
         var _loc6_:int = 0;
         while(_loc6_ < Constants_Outerspace.SECTOR_CONTAINER_IN_ROW)
         {
            if(param2 >= this.coordsY[_loc6_] && param2 < this.coordsY[_loc6_ + 1])
            {
               _loc4_ = _loc6_;
               break;
            }
            _loc6_++;
         }
         return new Point(_loc3_,_loc4_);
      }
      
      public function displayInitEffect() : void
      {
         var _loc1_:int = 0;
         while(_loc1_ < Constants_Outerspace.SECTOR_CONTAINER_IN_COLUMN)
         {
            setTimeout(this.flashLine,20 * _loc1_,this._linesX[_loc1_]);
            _loc1_++;
         }
      }
      
      private function flashLine(param1:OuterSpaceGalaxyMapHighlightLine) : void
      {
         var line:OuterSpaceGalaxyMapHighlightLine = param1;
         GTweener.removeTweens(line);
         GTweener.to(line,0.1,{"alpha":1},{
            "ease":Quintic.easeOut,
            "onComplete":function():void
            {
               GTweener.removeTweens(line);
               GTweener.to(line,0.4,{"alpha":0},{"ease":Quintic.easeOut});
            }
         });
      }
      
      public function destroy() : void
      {
         this._linesX = null;
         this._linesY = null;
         while(this._grid.numChildren > 0)
         {
            this._grid.removeChildAt(0);
         }
         this.removeEvents();
      }
   }
}

