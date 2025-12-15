package com.goodgamestudios.galaxy.model.components.outerspace
{
   import com.goodgamestudios.commanding.CommandController;
   import com.goodgamestudios.galaxy.constants.Constants_CliendCommands;
   import com.goodgamestudios.galaxy.constants.Constants_LayoutStates;
   import com.goodgamestudios.galaxy.constants.Constants_Outerspace;
   import com.goodgamestudios.galaxy.controller.commandVO.outerspace.C2SGetStationsVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyBasicData;
   import com.goodgamestudios.galaxy.outerspace.helper.OuterSpaceSectorHelper;
   import com.goodgamestudios.galaxy.outerspace.vo.IOuterSpaceObjectVO;
   import com.goodgamestudios.galaxy.outerspace.vo.InteractiveOuterSpaceObjectVO;
   import com.goodgamestudios.galaxy.outerspace.vo.sector.BasicSectorVO;
   import com.goodgamestudios.galaxy.outerspace.vo.sectorobject.StationOuterSpaceObjectVO;
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   import com.goodgamestudios.signal.ArraySignal;
   import com.goodgamestudios.signal.NoneValueSignal;
   import com.goodgamestudios.signal.PointSignal;
   import com.goodgamestudios.utils.DictionaryUtil;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   import flash.utils.getTimer;
   
   public class GalaxyOuterSpaceSectorData extends GalaxyBasicData
   {
      
      private var _allSectors:Dictionary = new Dictionary();
      
      private var _cameraPos:Point;
      
      public var lastStationCoordinates:Point;
      
      private var _centerCurrentStation:Boolean;
      
      public var sectorMapMoveSignal:PointSignal = new PointSignal();
      
      public var stationListFromServerSignal:NoneValueSignal = new NoneValueSignal();
      
      public var sectorMapWasMovedSignal:ArraySignal = new ArraySignal();
      
      public function GalaxyOuterSpaceSectorData()
      {
         super();
         this.destroy();
         updateInterval = 500;
      }
      
      public function get centerCurrentStation() : Boolean
      {
         return this._centerCurrentStation;
      }
      
      public function set centerCurrentStation(param1:Boolean) : void
      {
         this._centerCurrentStation = param1;
      }
      
      override public function executeUpdate(param1:Number) : void
      {
         var _loc2_:String = null;
         for each(_loc2_ in DictionaryUtil.getKeys(this._allSectors))
         {
            (this._allSectors[_loc2_] as BasicSectorVO).update();
         }
      }
      
      public function parseOuterSpaceSectorObject(param1:Object, param2:int) : IOuterSpaceObjectVO
      {
         var _loc3_:IOuterSpaceObjectVO = null;
         if(!param1)
         {
            return null;
         }
         _loc3_ = new StationOuterSpaceObjectVO();
         _loc3_.parseObjectInfo(param1,param2);
         return _loc3_;
      }
      
      public function parseStationsInfos(param1:Array, param2:int) : void
      {
         var _loc3_:Point = null;
         var _loc4_:Point = null;
         var _loc5_:Object = null;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:BasicSectorVO = null;
         if(Boolean(param1) && param1.length > 0)
         {
            for each(_loc5_ in param1)
            {
               _loc4_ = new Point(_loc5_.X,_loc5_.Y);
               _loc3_ = OuterSpaceSectorHelper.serverPosToPixelPos(_loc4_);
               _loc6_ = Math.floor(_loc3_.x / Constants_Outerspace.SECTOR_SIZE_X) * Constants_Outerspace.SECTOR_SIZE_X;
               _loc7_ = Math.floor(_loc3_.y / Constants_Outerspace.SECTOR_SIZE_Y) * Constants_Outerspace.SECTOR_SIZE_Y;
               _loc8_ = this.getSectorVO(new Point(_loc6_,_loc7_));
               _loc8_.fillObjectInfo(_loc5_,param2);
            }
            this.stationListFromServerSignal.signal();
         }
      }
      
      public function updateSectorViewport(param1:Vector.<BasicSectorVO>, param2:Rectangle) : void
      {
         var _loc3_:BasicSectorVO = null;
         if(this.layoutManager.currentState == Constants_LayoutStates.STATE_OUTERSPACESECTOR && param1.length > 0)
         {
            for each(_loc3_ in param1)
            {
               if(!_loc3_.isCached)
               {
                  this.getStationsFromServer(_loc3_.x,_loc3_.y,_loc3_.x + Constants_Outerspace.SECTOR_SIZE_X,_loc3_.y + Constants_Outerspace.SECTOR_SIZE_Y);
                  _loc3_.cacheTime = Constants_Outerspace.SECTOR_CACHE_TIME + getTimer();
               }
            }
         }
      }
      
      private function getStationsFromServer(param1:Number, param2:Number, param3:Number, param4:Number) : void
      {
         var _loc5_:int = param1 / Constants_Outerspace.POSITION_TILE_SIZE_X;
         var _loc6_:int = param2 / Constants_Outerspace.POSITION_TILE_SIZE_Y;
         var _loc7_:int = param3 / Constants_Outerspace.POSITION_TILE_SIZE_X;
         var _loc8_:int = param4 / Constants_Outerspace.POSITION_TILE_SIZE_Y;
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SGetStationsVO(_loc5_,_loc6_,_loc7_,_loc8_));
      }
      
      public function getSectorVO(param1:Point) : BasicSectorVO
      {
         var _loc2_:String = String(param1.x + "_" + param1.y);
         if(!this._allSectors[_loc2_])
         {
            this._allSectors[_loc2_] = this.createNewSectorVO(param1);
         }
         return this._allSectors[_loc2_];
      }
      
      public function getOuterSpaceObjectVO(param1:int) : InteractiveOuterSpaceObjectVO
      {
         var _loc2_:InteractiveOuterSpaceObjectVO = null;
         var _loc3_:BasicSectorVO = null;
         for each(_loc3_ in this._allSectors)
         {
            if(_loc3_.objectInSector(param1))
            {
               _loc2_ = _loc3_.getOuterSpaceObjectVOById(param1);
            }
         }
         return _loc2_;
      }
      
      private function createNewSectorVO(param1:Point) : BasicSectorVO
      {
         var _loc2_:BasicSectorVO = new BasicSectorVO();
         _loc2_.x = param1.x;
         _loc2_.y = param1.y;
         return _loc2_;
      }
      
      public function joinStationAndSaveCurrentPosition(param1:int) : void
      {
         this.saveCameraData();
         CommandController.instance.executeCommand(Constants_CliendCommands.COMMAND_JOIN_STATION,[param1]);
      }
      
      public function joinMyMainStation() : void
      {
         var _loc1_:int = GalaxyModel.userData.stationList.getMainStationVO().objectID;
         CommandController.instance.executeCommand(Constants_CliendCommands.COMMAND_JOIN_STATION,[_loc1_]);
         this.centerCurrentStation = true;
      }
      
      public function joinMyLastViewedStation() : void
      {
         var _loc1_:int = GalaxyModel.userData.stationList.lastViewedOwnStationId;
         CommandController.instance.executeCommand(Constants_CliendCommands.COMMAND_JOIN_STATION,[_loc1_]);
         this.centerCurrentStation = true;
      }
      
      public function saveCameraData(param1:Point = null) : void
      {
         var _loc2_:Point = null;
         if(param1)
         {
            this._cameraPos = param1;
         }
         if(Boolean(this.layoutManager.outerSpaceSectorScreen) && Boolean(this.layoutManager.outerSpaceSectorScreen.outerSpaceSectorMap))
         {
            _loc2_ = this.layoutManager.outerSpaceSectorScreen.outerSpaceSectorMap.camera.getCenteredMapPosition();
            this._cameraPos = _loc2_;
         }
      }
      
      public function get cameraPos() : Point
      {
         return this._cameraPos;
      }
      
      public function resetAllSectors() : void
      {
         var _loc1_:BasicSectorVO = null;
         for each(_loc1_ in this._allSectors)
         {
         }
         this._allSectors = new Dictionary();
      }
      
      public function resetAllSectorCacheTime() : void
      {
         var _loc1_:BasicSectorVO = null;
         for each(var _loc4_ in this._allSectors)
         {
            _loc1_ = _loc4_;
            _loc4_;
            _loc1_.cacheTime = 0;
         }
      }
      
      public function get sectorAmount() : int
      {
         var _loc2_:BasicSectorVO = null;
         var _loc1_:int = 0;
         for each(var _loc5_ in this._allSectors)
         {
            _loc2_ = _loc5_;
            _loc5_;
            _loc1_++;
         }
         return _loc1_;
      }
      
      override public function destroy() : void
      {
         this.lastStationCoordinates = null;
         this._centerCurrentStation = true;
         this._cameraPos = new Point(0,0);
         this.resetAllSectors();
         super.destroy();
      }
      
      protected function get layoutManager() : GalaxyLayoutManager
      {
         return GalaxyLayoutManager.getInstance();
      }
   }
}

