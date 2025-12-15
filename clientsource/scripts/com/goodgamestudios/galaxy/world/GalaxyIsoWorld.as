package com.goodgamestudios.galaxy.world
{
   import com.goodgamestudios.basic.EnvGlobalsHandler;
   import com.goodgamestudios.basic.IEnvironmentGlobals;
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.constants.shared.BaseType;
   import com.goodgamestudios.galaxy.factories.GalaxyWorldObjectCreator;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.ingameevents.interfaces.IIsoIngameEventProxy;
   import com.goodgamestudios.galaxy.world.battleSystem.GalaxyBattleSystem;
   import com.goodgamestudios.galaxy.world.objects.GalaxyInteractiveFloorObject;
   import com.goodgamestudios.galaxy.world.objects.background.immobile.ImmobileBackground;
   import com.goodgamestudios.galaxy.world.objects.building.basic.BasicBuilding;
   import com.goodgamestudios.galaxy.world.objects.building.buildingvisualeffectsproperties.ResourceBuildingVisualObject;
   import com.goodgamestudios.galaxy.world.objects.building.buildingvisualeffectsproperties.VisualProperties;
   import com.goodgamestudios.galaxy.world.objects.building.decoration.ResourceDecorationBuilding;
   import com.goodgamestudios.galaxy.world.objects.building.defense.DefenseBuilding;
   import com.goodgamestudios.galaxy.world.objects.building.states.BuildInProgressBuildingState;
   import com.goodgamestudios.galaxy.world.objects.building.states.BuildStoppedBuildingState;
   import com.goodgamestudios.galaxy.world.objects.tube.BuildingTube;
   import com.goodgamestudios.galaxy.world.objects.tube.basic.BasicTube;
   import com.goodgamestudios.galaxy.world.tubesystem.GalaxyTubeSystem;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.HealthComponent;
   import com.goodgamestudios.galaxy.world.vo.component.boostcomponent.BoostComponent;
   import com.goodgamestudios.isocore.IsoMouse;
   import com.goodgamestudios.isocore.IsoWorld;
   import com.goodgamestudios.isocore.VisualElement;
   import com.goodgamestudios.isocore.objects.IsoObject;
   import com.goodgamestudios.isocore.signal.isoobject.IsoObjectSignal;
   import com.goodgamestudios.isocore.vo.VisualVO;
   import com.goodgamestudios.isocore.vo.WorldVO;
   import com.goodgamestudios.signal.ArraySignal;
   import com.goodgamestudios.signal.NoneValueSignal;
   import com.goodgamestudios.signal.PointSignal;
   import flash.display.Sprite;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class GalaxyIsoWorld extends IsoWorld
   {
      
      public static const WORLDSTATE_RUN:int = 0;
      
      public static const WORLDSTATE_DECOMODE:int = 1;
      
      private var _worldState:int = 0;
      
      public var isoObjectMouseDownSignal:IsoObjectSignal = new IsoObjectSignal();
      
      public var isoObjectMouseUpSignal:IsoObjectSignal = new IsoObjectSignal();
      
      public var isoObjectMouseOverSignal:IsoObjectSignal = new IsoObjectSignal();
      
      public var isoObjectMouseOutSignale:IsoObjectSignal = new IsoObjectSignal();
      
      public var isoObjectDragUpdateSignal:IsoObjectSignal = new IsoObjectSignal();
      
      public var hideMenuSignal:IsoObjectSignal = new IsoObjectSignal();
      
      public var showMenuSignal:IsoObjectSignal = new IsoObjectSignal();
      
      public var infoToolTipSignal:ArraySignal = new ArraySignal();
      
      public var isoWorldPlaceUnitsSignal:PointSignal = new PointSignal();
      
      public var isoWorldUseWeaponSignal:PointSignal = new PointSignal();
      
      public var isoWorldPositionSignal:NoneValueSignal = new NoneValueSignal();
      
      public var isoWorldGroundUpdatedSignal:NoneValueSignal = new NoneValueSignal();
      
      private var tubeSystem:GalaxyTubeSystem;
      
      public var battleSystem:GalaxyBattleSystem;
      
      public function GalaxyIsoWorld()
      {
         super();
      }
      
      override public function initWorld() : void
      {
         map = new GalaxyIsoMap(this);
         super.initWorld();
         this.isoObjectDragUpdateSignal.add(this.onIsoObjectDragUpdate);
         camera = new GalaxyIsoCamera(new Rectangle(0,0,800,600),this);
         if(this.env.hasNetworkBuddies)
         {
            camera.stage_height_mod = -Constants_Basic.BUDDY_PANEL_HEIGHT;
         }
         this.tubeSystem = new GalaxyTubeSystem(this);
         this.battleSystem = new GalaxyBattleSystem(this);
      }
      
      public function set worldState(param1:int) : void
      {
         if(this._worldState == param1)
         {
            return;
         }
         this._worldState = param1;
         switch(this._worldState)
         {
            case WORLDSTATE_RUN:
               this.galaxyIsoMouse.switchState(IsoMouse.ISOMOUSE_STATE_FREE);
               break;
            case WORLDSTATE_DECOMODE:
               this.galaxyIsoMouse.switchState(IsoMouse.ISOMOUSE_STATE_SNAP);
         }
         this.checkBuildMode();
      }
      
      private function checkBuildMode() : void
      {
         this.galaxyIsoMap.removeBuildingGrid();
         this.tubeSystem.removeBuildingTubes();
         switch(this._worldState)
         {
            case WORLDSTATE_RUN:
               this.tubeSystem.addBuildingTubes();
               break;
            case WORLDSTATE_DECOMODE:
               this.galaxyIsoMap.drawBuildingGrid();
         }
         zSortWorld();
         this.changeWorldState(this._worldState);
      }
      
      public function changeWorldState(param1:int) : void
      {
         var _loc2_:Array = null;
         var _loc3_:BasicTube = null;
         if(param1 != this._worldState)
         {
            this.worldState = param1;
            _loc2_ = _objectCollection.getObjectsByGroup(GalaxyWorldObjectCreator.GROUP_TUBE);
            for each(_loc3_ in _loc2_)
            {
               _loc3_.showExpandButtons(this.worldState);
            }
         }
      }
      
      public function get worldState() : int
      {
         return this._worldState;
      }
      
      override protected function onIsoObjectStartDrag(param1:IsoObject) : void
      {
         super.onIsoObjectStartDrag(param1);
         this.onIsoObjectDragUpdate(param1);
         this.drawAllHitAreas();
      }
      
      override protected function onIsoObjectStopDrag(param1:IsoObject) : void
      {
         super.onIsoObjectStopDrag(param1);
         this.removeAllHitAreas();
         this.setBuildingTransparencyToFalse();
         this.cleanUpDragging(param1);
      }
      
      private function cleanUpDragging(param1:IsoObject) : void
      {
         var _loc2_:GalaxyWorldObjectVO = param1.getVisualVO() as GalaxyWorldObjectVO;
         var _loc3_:BoostComponent = _loc2_.getComponent(BoostComponent.TYPE) as BoostComponent;
         if(_loc3_)
         {
            this.hideDecoBoosterEffectOnResourceBuildings();
            (param1 as BasicBuilding).removeStaticItemByType(null);
         }
      }
      
      public function drawAllHitAreas() : void
      {
         var _loc2_:BasicBuilding = null;
         var _loc1_:Array = _objectCollection.getObjectsByGroup(GalaxyWorldObjectCreator.GROUP_BUILDING);
         for each(_loc2_ in _loc1_)
         {
            _loc2_.drawFocusArea();
         }
      }
      
      public function removeAllHitAreas() : void
      {
         var _loc2_:BasicBuilding = null;
         var _loc1_:Array = _objectCollection.getObjectsByGroup(GalaxyWorldObjectCreator.GROUP_BUILDING);
         for each(_loc2_ in _loc1_)
         {
            _loc2_.removeHitArea();
         }
      }
      
      override protected function addObjectCollection() : void
      {
         _objectCollection = new GalaxyIsoWorldObjectCollection();
      }
      
      override protected function addLayerCollection() : void
      {
         _layerCollection = new GalaxyIsoWorldLayerCollection(worldLayer);
      }
      
      public function get unitLayer() : Sprite
      {
         return (layerCollection as GalaxyIsoWorldLayerCollection).unitLayer;
      }
      
      override public function buildWorldFromLevelVO(param1:WorldVO) : Boolean
      {
         GalaxyModel.gfxData.animationActive = GalaxyModel.localData.readAnimation();
         levelData = param1.getCurrentLevelVO();
         map.init(new Point(Constants_Basic.ISOTILESIZE_X,Constants_Basic.ISOTILESIZE_Y));
         map.updateBuildingGround();
         mouse = new GalaxyIsoMouse(this);
         camera.resizeViewPort(stage.stageWidth,stage.stageHeight);
         loadBackground();
         loadObjects();
         this.loadTubes();
         startWorld();
         zSortWorld();
         camera.zoom100pCenter();
         return true;
      }
      
      public function animation() : void
      {
         var _loc2_:BasicBuilding = null;
         var _loc1_:Array = objectCollection.getObjectsByGroup(GalaxyWorldObjectCreator.GROUP_BUILDING);
         for each(_loc2_ in _loc1_)
         {
            if(GalaxyModel.gfxData.animationActive)
            {
               _loc2_.startAllAnimations();
            }
            else
            {
               _loc2_.stopAllAnimations();
            }
         }
      }
      
      public function getConcreteClassForVO(param1:VisualVO) : GalaxyInteractiveFloorObject
      {
         var _loc2_:VisualElement = _objectCollection.getIsoObjectById(param1.objectID);
         return _loc2_ as GalaxyInteractiveFloorObject;
      }
      
      override public function updateBuilddingground() : void
      {
         removeAllObjectsByGroup(GalaxyWorldObjectCreator.GROUP_TUBE);
         map.updateBuildingGround();
         this.loadTubes();
         this.galaxyIsoMap.drawBuildingGrid();
         this.updateBackgroundPos();
         _map.updateCollisionMap();
         _zSortThisFrame = true;
      }
      
      override protected function updateBackgroundPos() : void
      {
         if(_background)
         {
            (_background as ImmobileBackground).addBackground();
         }
      }
      
      public function loadTubes() : void
      {
         GalaxyModel.movingData.destroySpaceMovings();
         this.tubeSystem.createTubes();
         if(GalaxyModel.gfxData.animationActive && GalaxyModel.stationData.stationInfo.objectType == BaseType.PVP)
         {
            GalaxyModel.movingData.startMoving();
         }
         map.updateCollisionMap();
         this.isoWorldGroundUpdatedSignal.signal();
      }
      
      public function addEventObjects() : void
      {
         var _loc1_:IIsoIngameEventProxy = null;
         if(GalaxyModel.ingameEventData.activ)
         {
            for each(_loc1_ in GalaxyModel.ingameEventData.getIsoEvents())
            {
               if(GalaxyModel.stationData.isUserStation)
               {
                  if(!GalaxyModel.stationData.isMainStation && !_loc1_.isVisibleInOutposts)
                  {
                     return;
                  }
                  _loc1_.createEventObjectVO();
                  addLevelElement(_loc1_.eventObjectVO);
               }
               else if(_loc1_.isVisibleInOtherStations)
               {
                  _loc1_.createEventObjectVO();
                  addLevelElement(_loc1_.eventObjectVO);
               }
            }
         }
      }
      
      public function updateBuildingTubes() : void
      {
         var _loc2_:BasicTube = null;
         var _loc1_:Array = _objectCollection.getObjectsByGroup(GalaxyWorldObjectCreator.GROUP_TUBE);
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_ is BuildingTube)
            {
               removeVisualElement(_loc2_);
            }
         }
         this.tubeSystem.createBuildingTubes();
      }
      
      public function setBuildingTransparencyToFalse() : void
      {
         var _loc1_:VisualElement = null;
         for each(_loc1_ in _objectCollection.isoObjects)
         {
            if(_loc1_ is BasicBuilding)
            {
               (_loc1_ as BasicBuilding).transparency = false;
            }
         }
      }
      
      private function onIsoObjectDragUpdate(param1:IsoObject) : void
      {
         if(param1 is ResourceDecorationBuilding)
         {
            this.showDecoBoosterEffectOnResourceBuildings(param1 as BasicBuilding,true);
         }
      }
      
      public function drawDefenceBuildingRangeCircle(param1:GalaxyWorldObjectVO) : void
      {
         this.galaxyIsoMap.drawCircle(param1);
      }
      
      public function removeDefenceBuildingRangeCircle() : void
      {
         this.galaxyIsoMap.removeCircle();
      }
      
      public function showDecoBoosterEffectOnResourceBuildings(param1:BasicBuilding, param2:Boolean = false) : void
      {
         var _loc5_:BoostComponent = null;
         var _loc6_:Vector.<BasicBuilding> = null;
         var _loc7_:Vector.<BasicBuilding> = null;
         var _loc8_:Vector.<BasicBuilding> = null;
         var _loc9_:BasicBuilding = null;
         var _loc10_:ResourceBuildingVisualObject = null;
         var _loc11_:Number = NaN;
         var _loc12_:GalaxyWorldObjectVO = null;
         var _loc13_:BasicBuilding = null;
         var _loc14_:BasicBuilding = null;
         var _loc15_:HealthComponent = null;
         var _loc16_:int = 0;
         var _loc17_:Rectangle = null;
         var _loc18_:Rectangle = null;
         if(param1.state is BuildInProgressBuildingState || param1.state is BuildStoppedBuildingState)
         {
            return;
         }
         param1.addStaticItemByType(null,null);
         var _loc3_:GalaxyWorldObjectVO = param1.getVisualVO() as GalaxyWorldObjectVO;
         var _loc4_:String = _loc3_.type.toLowerCase();
         if(_loc4_ == Constants_Basic.BUILDING_CATEGORY_DECO.toLowerCase())
         {
            _loc5_ = _loc3_.getComponent(BoostComponent.TYPE) as BoostComponent;
            if(_loc5_)
            {
               _loc6_ = this.getBuidlingsByType(_loc5_.boostType);
               _loc7_ = new Vector.<BasicBuilding>();
               _loc8_ = new Vector.<BasicBuilding>();
               for each(_loc9_ in _loc6_)
               {
                  _loc15_ = _loc9_.buildingVO.getComponent(HealthComponent.TYPE) as HealthComponent;
                  if(!_loc15_.isDeadByHitPoints)
                  {
                     _loc16_ = _loc5_.boostRange;
                     _loc17_ = param1.getRect();
                     this.addRangeToRect(_loc17_,_loc16_);
                     _loc18_ = _loc9_.getRect();
                     if(_loc17_.intersects(_loc18_))
                     {
                        _loc7_.push(_loc9_);
                     }
                     else
                     {
                        _loc8_.push(_loc9_);
                     }
                  }
               }
               for each(_loc13_ in _loc7_)
               {
                  _loc10_ = new ResourceBuildingVisualObject();
                  _loc12_ = _loc13_.getVisualVO() as GalaxyWorldObjectVO;
                  _loc11_ = this.findDecorationBuildingAndCalcRangeBoost(_loc12_);
                  _loc10_.totalBoost = _loc11_;
                  _loc10_.inRange = true;
                  _loc13_.addStaticItemByType(_loc4_,new VisualProperties(_loc10_));
               }
               if(!param2)
               {
                  return;
               }
               for each(_loc14_ in _loc8_)
               {
                  _loc10_ = new ResourceBuildingVisualObject();
                  _loc12_ = _loc14_.getVisualVO() as GalaxyWorldObjectVO;
                  _loc11_ = this.findDecorationBuildingAndCalcRangeBoost(_loc12_);
                  _loc10_.totalBoost = _loc11_;
                  _loc10_.inRange = false;
                  _loc14_.addStaticItemByType(_loc4_,new VisualProperties(_loc10_));
               }
            }
         }
      }
      
      private function getBuidlingsByType(param1:String) : Vector.<BasicBuilding>
      {
         var _loc4_:BasicBuilding = null;
         var _loc5_:HealthComponent = null;
         var _loc2_:Vector.<BasicBuilding> = new Vector.<BasicBuilding>();
         var _loc3_:Array = objectCollection.getObjectsByGroup(GalaxyWorldObjectCreator.GROUP_BUILDING);
         for each(_loc4_ in _loc3_)
         {
            _loc5_ = _loc4_.buildingVO.getComponent(HealthComponent.TYPE) as HealthComponent;
            if(!_loc5_.isDeadByHitPoints)
            {
               if(_loc4_.type == param1)
               {
                  _loc2_.push(_loc4_);
               }
            }
         }
         return _loc2_;
      }
      
      public function hideDecoBoosterEffectOnResourceBuildings() : void
      {
         var _loc2_:BasicBuilding = null;
         var _loc1_:Array = objectCollection.getObjectsByGroup(GalaxyWorldObjectCreator.GROUP_BUILDING);
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_.type == "Resource")
            {
               _loc2_.removeStaticItemByType(Constants_Basic.BUILDING_CATEGORY_DECO);
            }
         }
      }
      
      public function findDecorationBuildingAndCalcRangeBoost(param1:GalaxyWorldObjectVO) : Number
      {
         var _loc4_:BasicBuilding = null;
         var _loc5_:BoostComponent = null;
         var _loc6_:int = 0;
         var _loc7_:Rectangle = null;
         var _loc8_:IsoObject = null;
         var _loc9_:Rectangle = null;
         var _loc2_:Number = 0;
         var _loc3_:Array = objectCollection.getObjectsByGroup(GalaxyWorldObjectCreator.GROUP_BUILDING);
         for each(_loc4_ in _loc3_)
         {
            _loc5_ = (_loc4_.getVisualVO() as GalaxyWorldObjectVO).getComponent(BoostComponent.TYPE) as BoostComponent;
            if((_loc5_) && _loc5_.boostType == param1.type && _loc4_.getVisualVO() != param1)
            {
               if(!(_loc4_.state is BuildInProgressBuildingState || _loc4_.state is BuildStoppedBuildingState))
               {
                  _loc6_ = _loc5_.boostRange;
                  _loc7_ = _loc4_.getRect();
                  this.addRangeToRect(_loc7_,_loc6_);
                  _loc8_ = _objectCollection.getIsoObjectById(param1.objectID) as IsoObject;
                  if(_loc8_)
                  {
                     _loc9_ = _loc8_.getRect();
                  }
                  else
                  {
                     new Rectangle();
                  }
                  if(_loc7_.intersects(_loc9_))
                  {
                     _loc2_ *= 100;
                     _loc2_ += _loc5_.boostValue * 100;
                     _loc2_ /= 100;
                  }
               }
            }
         }
         return _loc2_;
      }
      
      private function addRangeToRect(param1:Rectangle, param2:int) : void
      {
         param1.x -= param2;
         param1.y -= param2;
         param1.width += param2 * 2;
         param1.height += param2 * 2;
      }
      
      public function get defendingBuildingsAmount() : int
      {
         var _loc1_:int = 0;
         var _loc3_:BasicBuilding = null;
         var _loc2_:Array = objectCollection.getObjectsByGroup(GalaxyWorldObjectCreator.GROUP_BUILDING);
         for each(_loc3_ in _loc2_)
         {
            if(_loc3_ is DefenseBuilding)
            {
               _loc1_++;
            }
         }
         return _loc1_;
      }
      
      override public function destroyWorld() : void
      {
         super.destroyWorld();
         this.isoObjectDragUpdateSignal.remove(this.onIsoObjectDragUpdate);
         this.battleSystem.destroy();
         this.tubeSystem.dispose();
         removeAllObjects();
      }
      
      override protected function getDefinitionName(param1:VisualVO) : String
      {
         var _loc2_:String = null;
         var _loc3_:* = this.objectClassPath + param1.group.toLowerCase();
         if(param1.type != "")
         {
            _loc3_ += "." + param1.type.toLowerCase();
         }
         _loc3_ += "::";
         return _loc3_ + param1.name + param1.type + param1.group;
      }
      
      private function get galaxyIsoMouse() : GalaxyIsoMouse
      {
         return mouse as GalaxyIsoMouse;
      }
      
      private function get galaxyIsoMap() : GalaxyIsoMap
      {
         return map as GalaxyIsoMap;
      }
      
      override public function get objectClassPath() : String
      {
         return Constants_Basic.OBJECT_CLASSPATH;
      }
      
      protected function get env() : IEnvironmentGlobals
      {
         return EnvGlobalsHandler.globals;
      }
   }
}

