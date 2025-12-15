package com.goodgamestudios.galaxy.model.components.station
{
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.constants.Constants_Resources;
   import com.goodgamestudios.galaxy.constants.Constants_Time;
   import com.goodgamestudios.galaxy.constants.shared.BuildingState;
   import com.goodgamestudios.galaxy.factories.GalaxyWorldObjectCreator;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyBasicData;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyWodData;
   import com.goodgamestudios.galaxy.outerspace.vo.IOuterSpaceObjectVO;
   import com.goodgamestudios.galaxy.outerspace.vo.sectorobject.StationOuterSpaceObjectVO;
   import com.goodgamestudios.galaxy.world.vo.GalaxyLevelVO;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.background.ImmobileBackgroundVO;
   import com.goodgamestudios.galaxy.world.vo.component.BaseDefinitionComponent;
   import com.goodgamestudios.galaxy.world.vo.component.BuildComponent;
   import com.goodgamestudios.galaxy.world.vo.component.HealthComponent;
   import com.goodgamestudios.galaxy.world.vo.component.HqComponent;
   import com.goodgamestudios.galaxy.world.vo.component.LevelComponent;
   import com.goodgamestudios.galaxy.world.vo.component.PortalComponent;
   import com.goodgamestudios.galaxy.world.vo.component.ProductionComponent;
   import com.goodgamestudios.galaxy.world.vo.component.StorageComponent;
   import com.goodgamestudios.galaxy.world.vo.component.TransportCapacityComponent;
   import com.goodgamestudios.isocore.IsoWorld;
   import com.goodgamestudios.isocore.signal.visualvo.IsoVisualVOSignal;
   import com.goodgamestudios.isocore.vo.IsoObjectVO;
   import com.goodgamestudios.isocore.vo.VisualVO;
   import com.goodgamestudios.isocore.vo.WorldVO;
   import com.goodgamestudios.isocore.vo.ground.BasicGroundVO;
   import com.goodgamestudios.observer.ObserverManager;
   import com.goodgamestudios.signal.IntSignal;
   import com.goodgamestudios.signal.NoneValueSignal;
   import com.goodgamestudios.stringhelper.TimeStringHelper;
   import flash.geom.Point;
   
   public class GalaxyStationData extends GalaxyBasicData
   {
      
      private var _stationInfo:IOuterSpaceObjectVO;
      
      private var _worldVO:WorldVO;
      
      private var _hqWodID:int;
      
      private var _hqLevel:int;
      
      private var _techLevel:int = 0;
      
      private var _techWodId:int = -1;
      
      private var _portalWodId:int;
      
      private var _unitConstructionPossible:Boolean;
      
      private var _factoryWodId:int = -1;
      
      public var stationDataUpdateSignal:NoneValueSignal = new NoneValueSignal();
      
      public var joinStationSignal:NoneValueSignal = new NoneValueSignal();
      
      public var isoWorldDataAddObject:IsoVisualVOSignal = new IsoVisualVOSignal();
      
      public var isoWorldDataRemoveObject:IntSignal = new IntSignal();
      
      public var isoWorldDataBuildingGroundChanged:NoneValueSignal = new NoneValueSignal();
      
      public var isoWorldRemoveObjectFromMouseSignal:IsoVisualVOSignal = new IsoVisualVOSignal();
      
      public var allBuildingsRepairedSignal:NoneValueSignal = new NoneValueSignal();
      
      public var stationResource:GalaxyStationRessources;
      
      public var userShield:GalaxyStationShield;
      
      private var voObserverManager:ObserverManager = new ObserverManager();
      
      public var joinedStationFromOutGameSignal:NoneValueSignal = new NoneValueSignal();
      
      private var stationJoined:int;
      
      public function GalaxyStationData()
      {
         super();
         updateInterval = 500;
         this.stationResource = new GalaxyStationRessources();
         this.userShield = new GalaxyStationShield();
      }
      
      public function parse_GST(param1:Object, param2:int = 0) : void
      {
         if(!param1)
         {
            return;
         }
         this._stationInfo = GalaxyModel.outerSpaceSectorData.parseOuterSpaceSectorObject(param1.S,param2);
         GalaxyModel.userData.stationList.lastViewedStationId = this._stationInfo.objectID;
         if(param1.O)
         {
            this._stationInfo.ownerInfo = GalaxyModel.ownerData.parseOwnerInfo(param1.O);
         }
         if(this.isMainStation)
         {
            this.stationCoordinates = new Point((this._stationInfo as StationOuterSpaceObjectVO).x,(this._stationInfo as StationOuterSpaceObjectVO).y);
         }
         this._worldVO = new WorldVO();
         var _loc3_:GalaxyLevelVO = new GalaxyLevelVO();
         this._worldVO.levelVOs.push(_loc3_);
         _loc3_.zsortType = IsoWorld.ZSORTTYPE_OBJECTBASED;
         _loc3_.background = new ImmobileBackgroundVO();
         _loc3_.backgroundPositionType = IsoWorld.BACKGROUND_POSITIONTYPE_DYNAMIC;
         this.parseMapObjects(_loc3_,param1.BD);
         this.parseBuildingGround(_loc3_,param1.BG);
         if(this.isUserStation)
         {
            this.parse_STL(param1.stl);
            this.parseShieldData(param1.S);
            GalaxyModel.buildConstructionList.parse_SCL(param1.scl);
         }
         GalaxyModel.movingData.setMaxSpaceBusStations(_loc3_.buildingGround.length);
         this.joinStationSignal.signal();
         this.updateStation(_loc3_);
      }
      
      public function parse_STL(param1:Object) : void
      {
         if(!param1)
         {
            this._techLevel = 0;
         }
         else
         {
            this._techLevel = param1.TL;
         }
      }
      
      public function parse_IRA(param1:Object) : void
      {
         this.updateObjectInfo(param1.B);
         this.updateStation();
         this.allBuildingsRepairedSignal.signal();
      }
      
      private function parseMapObjects(param1:GalaxyLevelVO, param2:Array) : void
      {
         var _loc3_:Object = null;
         var _loc4_:VisualVO = null;
         param1.mapObjects = [];
         for each(_loc3_ in param2)
         {
            _loc4_ = this.parseMapObject(_loc3_);
            (_loc4_ as IsoObjectVO).wasOnMap = true;
            param1.mapObjects.push(_loc4_);
            if(_loc4_ is GalaxyWorldObjectVO)
            {
               this.voObserverManager.subscribeOnce(_loc4_ as GalaxyWorldObjectVO);
            }
         }
      }
      
      private function parseMapObject(param1:Object) : VisualVO
      {
         var _loc2_:int = int(param1.WID);
         var _loc3_:VisualVO = GalaxyModel.worldObjectData.createVObyWodIdAndNode(GalaxyWodData.WODS,_loc2_) as VisualVO;
         _loc3_.loadFromParamObject(param1);
         return _loc3_;
      }
      
      private function parseBuildingGround(param1:GalaxyLevelVO, param2:Array) : void
      {
         var _loc3_:Object = null;
         var _loc4_:int = 0;
         var _loc5_:BasicGroundVO = null;
         param1.buildingGround = new Vector.<BasicGroundVO>();
         for each(_loc3_ in param2)
         {
            _loc4_ = int(_loc3_.WID);
            _loc5_ = GalaxyModel.worldObjectData.createVObyWodIdAndNode(GalaxyWodData.WODS,_loc4_) as BasicGroundVO;
            _loc5_.loadFromParamObject(_loc3_);
            param1.buildingGround.push(_loc5_);
            if(_loc4_ == Constants_Basic.START_GROUND_WOD_ID)
            {
               param1.startPointX = _loc5_.x;
               param1.startPointY = _loc5_.y;
            }
         }
      }
      
      public function updateStation(param1:GalaxyLevelVO = null) : void
      {
         var _loc2_:GalaxyWorldObjectVO = null;
         var _loc3_:BuildComponent = null;
         var _loc4_:ProductionComponent = null;
         var _loc5_:StorageComponent = null;
         var _loc6_:LevelComponent = null;
         var _loc7_:TransportCapacityComponent = null;
         if(!param1)
         {
            param1 = this.galaxyLevelVO;
         }
         if(!this.isUserStation)
         {
            return;
         }
         this.stationResource.dispose();
         for each(_loc2_ in param1.mapObjects)
         {
            _loc3_ = _loc2_.getComponent(BuildComponent.TYPE) as BuildComponent;
            if(!(_loc3_.buildingState == BuildingState.BUILDINPROGRESS || _loc3_.buildingState == BuildingState.BUILDSTOPPED))
            {
               if(_loc2_.getComponent(HqComponent.TYPE))
               {
                  _loc6_ = _loc2_.getComponent(LevelComponent.TYPE) as LevelComponent;
                  this._hqWodID = _loc2_.wodId;
                  this._hqLevel = _loc6_.level;
               }
               if(_loc2_.getComponent(PortalComponent.TYPE))
               {
                  this._portalWodId = _loc2_.wodId;
               }
               if(_loc2_.getComponent(TransportCapacityComponent.TYPE))
               {
                  _loc7_ = _loc2_.getComponent(TransportCapacityComponent.TYPE) as TransportCapacityComponent;
                  GalaxyModel.spacePortData.setCapacity(this._stationInfo.objectID,_loc7_.capacity);
               }
               _loc4_ = _loc2_.getComponent(ProductionComponent.TYPE) as ProductionComponent;
               if(_loc4_)
               {
                  this.stationResource.addProductionValue(_loc4_);
                  if(_loc4_.resourceType == Constants_Resources.SHIPYARD)
                  {
                     this._unitConstructionPossible = true;
                  }
               }
               _loc5_ = _loc2_.getComponent(StorageComponent.TYPE) as StorageComponent;
               if(_loc5_)
               {
                  this.stationResource.addStorageValue(_loc5_);
               }
            }
         }
         this.stationDataUpdateSignal.signal();
      }
      
      public function parseShieldData(param1:Object) : void
      {
         if(this.isUserStation)
         {
            this.userShield.parseData(param1);
            GalaxyModel.premiumShopData.onUsedConfirmedSignal.signal();
         }
         else if(this._stationInfo)
         {
            this._stationInfo.parseShieldInfo(param1);
         }
      }
      
      override public function executeUpdate(param1:Number) : void
      {
         this.voObserverManager.notify(param1);
         this.userShield.update(param1);
         if(this.stationInfo)
         {
            this.stationInfo.update(param1);
         }
      }
      
      public function getBuildingAmountInStationByBaseID(param1:int) : int
      {
         var _loc3_:GalaxyWorldObjectVO = null;
         var _loc4_:BaseDefinitionComponent = null;
         var _loc2_:int = 0;
         for each(_loc3_ in this.galaxyLevelVO.mapObjects)
         {
            _loc4_ = _loc3_.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
            if(param1 == _loc4_.baseID)
            {
               _loc2_++;
            }
         }
         return _loc2_;
      }
      
      public function updateObjectInfo(param1:Array) : Boolean
      {
         var _loc3_:Object = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:VisualVO = null;
         var _loc7_:BuildComponent = null;
         if(!param1)
         {
            return false;
         }
         var _loc2_:int = int(param1.length);
         if(_loc2_ == 0)
         {
            return false;
         }
         for each(_loc3_ in param1)
         {
            _loc4_ = int(_loc3_.OID);
            _loc5_ = int(_loc3_.S);
            _loc6_ = this.getObjectById(_loc4_);
            if(_loc6_)
            {
               if(_loc6_ is GalaxyWorldObjectVO)
               {
                  _loc7_ = GalaxyWorldObjectVO(_loc6_).getComponent(BuildComponent.TYPE) as BuildComponent;
                  if(_loc7_)
                  {
                     _loc7_.buildingState = _loc5_;
                  }
                  if(_loc5_ == BuildingState.TOREMOVE)
                  {
                     this.isoWorldRemoveObjectFromMouseSignal.signal(_loc6_);
                     this.removeObjectFromLevelVO(_loc6_.objectID,true);
                     return true;
                  }
               }
               _loc6_.updateValues(_loc3_);
            }
         }
         return true;
      }
      
      public function updateHealthOfBuildings(param1:Array) : void
      {
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:VisualVO = null;
         var _loc8_:HealthComponent = null;
         if(!param1)
         {
            return;
         }
         var _loc2_:int = int(param1.length);
         if(_loc2_ == 0)
         {
            return;
         }
         for each(_loc3_ in param1)
         {
            _loc4_ = int(_loc3_[0]);
            _loc5_ = int(_loc3_[1]);
            _loc6_ = int(_loc3_[2]);
            _loc7_ = this.getObjectById(_loc4_);
            if((Boolean(_loc7_)) && _loc7_ is GalaxyWorldObjectVO)
            {
               _loc8_ = GalaxyWorldObjectVO(_loc7_).getComponent(HealthComponent.TYPE) as HealthComponent;
               _loc8_.maxHitpoints = _loc6_;
               _loc8_.hitpoints = _loc5_;
            }
         }
      }
      
      public function addNewObject(param1:Object) : void
      {
         var _loc2_:Object = param1.NO;
         if(!_loc2_)
         {
            return;
         }
         var _loc3_:VisualVO = this.parseMapObject(_loc2_);
         if(_loc3_ is BasicGroundVO)
         {
            this.galaxyLevelVO.buildingGround.push(_loc3_);
            GalaxyModel.movingData.setMaxSpaceBusStations(this.galaxyLevelVO.buildingGround.length);
            this.isoWorldDataBuildingGroundChanged.signal();
         }
         else
         {
            this.removeObjectFromLevelVO(_loc3_.objectID);
            (_loc3_ as IsoObjectVO).wasOnMap = true;
            this.galaxyLevelVO.mapObjects.push(_loc3_);
            if(_loc3_ is GalaxyWorldObjectVO)
            {
               this.voObserverManager.subscribeOnce(_loc3_ as GalaxyWorldObjectVO);
            }
            this.isoWorldDataAddObject.signal(_loc3_);
         }
         this.updateStation();
      }
      
      private function removeObjectFromLevelVO(param1:int, param2:Boolean = false) : void
      {
         var _loc4_:VisualVO = null;
         if(!this.galaxyLevelVO)
         {
            return;
         }
         var _loc3_:int = 0;
         while(_loc3_ < this.galaxyLevelVO.mapObjects.length)
         {
            _loc4_ = this.galaxyLevelVO.mapObjects[_loc3_];
            if(_loc4_.objectID == param1)
            {
               this.galaxyLevelVO.mapObjects.splice(_loc3_,1);
               if(_loc4_ is GalaxyWorldObjectVO)
               {
                  this.voObserverManager.unsubscribe(_loc4_ as GalaxyWorldObjectVO);
               }
               break;
            }
            _loc3_++;
         }
         this.isoWorldDataRemoveObject.signal(param1);
         if(!param2)
         {
            this.updateStation();
         }
      }
      
      public function get isHQInRepairProgress() : Boolean
      {
         var _loc1_:GalaxyWorldObjectVO = null;
         var _loc2_:BuildComponent = null;
         var _loc3_:HqComponent = null;
         for each(_loc1_ in this.galaxyLevelVO.mapObjects)
         {
            _loc2_ = _loc1_.getComponent(BuildComponent.TYPE) as BuildComponent;
            _loc3_ = _loc1_.getComponent(HqComponent.TYPE) as HqComponent;
            if(Boolean(_loc3_) && _loc2_.buildingState == BuildingState.REPAIRINPROGRESS)
            {
               return true;
            }
         }
         return false;
      }
      
      public function get isSpaceportInRepairProgress() : Boolean
      {
         var _loc1_:GalaxyWorldObjectVO = null;
         var _loc2_:BuildComponent = null;
         var _loc3_:TransportCapacityComponent = null;
         for each(_loc1_ in this.galaxyLevelVO.mapObjects)
         {
            _loc2_ = _loc1_.getComponent(BuildComponent.TYPE) as BuildComponent;
            _loc3_ = _loc1_.getComponent(TransportCapacityComponent.TYPE) as TransportCapacityComponent;
            if(Boolean(_loc3_) && _loc2_.buildingState == BuildingState.REPAIRINPROGRESS)
            {
               return true;
            }
         }
         return false;
      }
      
      public function get isFactoryInRepairProgress() : Boolean
      {
         var _loc1_:GalaxyWorldObjectVO = null;
         var _loc2_:BuildComponent = null;
         for each(_loc1_ in this.galaxyLevelVO.mapObjects)
         {
            _loc2_ = _loc1_.getComponent(BuildComponent.TYPE) as BuildComponent;
            if(_loc1_.name == GalaxyWorldObjectCreator.NAME_SHIPYARD && _loc2_.buildingState == BuildingState.REPAIRINPROGRESS)
            {
               this._factoryWodId = _loc1_.wodId;
               return true;
            }
         }
         return false;
      }
      
      public function get isTechInRepairProgress() : Boolean
      {
         var _loc1_:GalaxyWorldObjectVO = null;
         var _loc2_:BuildComponent = null;
         for each(_loc1_ in this.galaxyLevelVO.mapObjects)
         {
            _loc2_ = _loc1_.getComponent(BuildComponent.TYPE) as BuildComponent;
            if(_loc1_.name == GalaxyWorldObjectCreator.NAME_TECH && _loc2_.buildingState == BuildingState.REPAIRINPROGRESS)
            {
               this._techWodId = _loc1_.wodId;
               return true;
            }
         }
         return false;
      }
      
      public function get isPopulationBuildinginRepairProgress() : Boolean
      {
         var _loc1_:GalaxyWorldObjectVO = null;
         var _loc2_:BuildComponent = null;
         var _loc3_:ProductionComponent = null;
         for each(_loc1_ in this.galaxyLevelVO.mapObjects)
         {
            _loc2_ = _loc1_.getComponent(BuildComponent.TYPE) as BuildComponent;
            _loc3_ = _loc1_.getComponent(ProductionComponent.TYPE) as ProductionComponent;
            if(_loc3_ && _loc3_.type == GalaxyWorldObjectCreator.NAME_POPULATION && _loc2_.buildingState == BuildingState.REPAIRINPROGRESS)
            {
               return true;
            }
         }
         return false;
      }
      
      public function get isABuildingDamaged() : Boolean
      {
         var _loc1_:GalaxyWorldObjectVO = null;
         var _loc2_:BuildComponent = null;
         for each(_loc1_ in this.galaxyLevelVO.mapObjects)
         {
            _loc2_ = _loc1_.getComponent(BuildComponent.TYPE) as BuildComponent;
            if(_loc2_.buildingState == BuildingState.REPAIRINPROGRESS)
            {
               return true;
            }
         }
         return false;
      }
      
      public function get maxBuildingRepairTime() : String
      {
         var _loc1_:GalaxyWorldObjectVO = null;
         var _loc2_:BuildComponent = null;
         for each(_loc1_ in this.galaxyLevelVO.mapObjects)
         {
            _loc2_ = _loc1_.getComponent(BuildComponent.TYPE) as BuildComponent;
            if(_loc2_.buildingState == BuildingState.REPAIRINPROGRESS)
            {
               return TimeStringHelper.getShortTimeString(_loc2_.progressTimeLeftInSeconds * Constants_Time.SEC2MILLISEC,TimeStringHelper.HOURS_MINUTES_SECONDS_FORMAT);
            }
         }
         return "";
      }
      
      public function getObjectById(param1:int) : VisualVO
      {
         var _loc3_:VisualVO = null;
         if(!this.galaxyLevelVO)
         {
            return null;
         }
         var _loc2_:int = 0;
         while(_loc2_ < this.galaxyLevelVO.mapObjects.length)
         {
            _loc3_ = this.galaxyLevelVO.mapObjects[_loc2_];
            if(_loc3_.objectID == param1)
            {
               return _loc3_;
            }
            _loc2_++;
         }
         return null;
      }
      
      public function get isUserStation() : Boolean
      {
         return this.ownerPlayerID == GalaxyModel.userData.playerID;
      }
      
      public function get ownerPlayerID() : int
      {
         if(Boolean(this._stationInfo) && Boolean(this._stationInfo.ownerInfo))
         {
            return this._stationInfo.ownerInfo.playerID;
         }
         return -1;
      }
      
      public function get stationID() : int
      {
         if(this._stationInfo)
         {
            return this._stationInfo.objectID as int;
         }
         return -1;
      }
      
      public function increaseStationJoined() : void
      {
         ++this.stationJoined;
      }
      
      public function get joinedStationFromOutGame() : Boolean
      {
         return this.stationJoined == 1;
      }
      
      override public function destroy() : void
      {
         this.dispose();
         super.destroy();
      }
      
      public function resetJoindedStations() : void
      {
         this.stationJoined = 0;
      }
      
      private function dispose() : void
      {
         var _loc1_:GalaxyWorldObjectVO = null;
         if(this.galaxyLevelVO)
         {
            for each(_loc1_ in this.galaxyLevelVO.mapObjects)
            {
               _loc1_.destroy();
               this.voObserverManager.unsubscribe(_loc1_);
            }
         }
         this._stationInfo = null;
         this._worldVO = null;
         this._unitConstructionPossible = false;
         this.voObserverManager.unsubscribeAllObserver();
      }
      
      public function get stationName() : String
      {
         if(this._stationInfo)
         {
            return this._stationInfo.stationNameString;
         }
         return "";
      }
      
      public function get stationInfo() : IOuterSpaceObjectVO
      {
         return this._stationInfo;
      }
      
      public function get hqLevel() : int
      {
         return this._hqLevel;
      }
      
      public function get hqWodID() : int
      {
         return this._hqWodID;
      }
      
      public function get techLevel() : int
      {
         return this._techLevel;
      }
      
      public function get techWodId() : int
      {
         return this._techWodId;
      }
      
      public function get factoryWodId() : int
      {
         return this._factoryWodId;
      }
      
      public function get portalWodId() : int
      {
         return this._portalWodId;
      }
      
      public function get unitConstructionPossible() : Boolean
      {
         return this._unitConstructionPossible;
      }
      
      public function get stationType() : int
      {
         if(this._stationInfo)
         {
            return this._stationInfo.objectType;
         }
         return -1;
      }
      
      public function get isMainStation() : Boolean
      {
         if(this._stationInfo)
         {
            return GalaxyModel.userData.stationList.getMainStationVO().objectID == this._stationInfo.objectID;
         }
         return false;
      }
      
      public function get stationCoordinates() : Point
      {
         if(this._stationInfo)
         {
            return new Point(this._stationInfo.x,this._stationInfo.y);
         }
         return null;
      }
      
      public function set stationCoordinates(param1:Point) : void
      {
         this._stationInfo.x = param1.x;
         this._stationInfo.y = param1.y;
      }
      
      public function get worldVO() : WorldVO
      {
         return this._worldVO;
      }
      
      private function get galaxyLevelVO() : GalaxyLevelVO
      {
         if(!this._worldVO)
         {
            return null;
         }
         return this._worldVO.getCurrentLevelVO() as GalaxyLevelVO;
      }
      
      public function get expansionAmount() : int
      {
         return this.galaxyLevelVO.buildingGround.length;
      }
   }
}

