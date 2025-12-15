package com.goodgamestudios.galaxy.model.components
{
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.factories.GalaxyWorldObjectCreator;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyBasicData;
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   import com.goodgamestudios.galaxy.world.GalaxyIsoWorld;
   import com.goodgamestudios.galaxy.world.objects.tube.basic.BasicTube;
   import com.goodgamestudios.galaxy.world.objects.unit.unit.BasicUnit;
   import com.goodgamestudios.galaxy.world.objects.unit.unit.SpaceBusUnitUnit;
   import com.goodgamestudios.galaxy.world.objects.unit.unit.SpaceCarUnitUnit;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.InteractiveAnimationComponent;
   import com.goodgamestudios.galaxy.world.vo.component.MovementComponent;
   import com.goodgamestudios.galaxy.world.vo.component.SpeedComponent;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.StringComponent;
   import com.goodgamestudios.isocore.VisualElement;
   import com.goodgamestudios.math.Random;
   import flash.geom.Point;
   
   public class GalaxyMovingData extends GalaxyBasicData
   {
      
      private var _countBusStations:int;
      
      private var _maxSpaceBusStations:int;
      
      private var busStationPositionList:Vector.<Point>;
      
      private const SPACE_CAR_PORTAL_POSITIONS:Array = [new Point(175,175),new Point(240,230),new Point(180,240)];
      
      public function GalaxyMovingData()
      {
         super();
         this.destroy();
         updateInterval = 500;
         GalaxyModel.gfxData.gfxAnimatedStateChangeSignal.add(this.onAnimationStateChanged);
      }
      
      public function startMoving() : void
      {
         this.countBusStations = 0;
         this.destroySpaceMovings();
         this.createSpaceBusses();
         this.createSpaceCars();
      }
      
      private function onAnimationStateChanged(param1:Boolean) : void
      {
         if(this.isoWorld == null)
         {
            return;
         }
         if(param1)
         {
            this.startMoving();
         }
         else
         {
            this.destroySpaceMovings();
         }
      }
      
      private function createSpaceBusses() : void
      {
         var _loc1_:Point = null;
         var _loc3_:BasicTube = null;
         var _loc4_:int = 0;
         this.busStationPositionList = new Vector.<Point>();
         var _loc2_:Array = this.isoWorld.objectCollection.getObjectsByGroup("Tube");
         for each(_loc3_ in _loc2_)
         {
            if(_loc3_.basicTubeVO.isBusStation)
            {
               _loc1_ = _loc3_.basicTubeVO.isoPos;
               this.busStationPositionList.push(_loc1_);
            }
         }
         _loc4_ = 0;
         while(_loc4_ < this.busStationPositionList.length)
         {
            if(_loc4_ + 1 < this.busStationPositionList.length)
            {
               _loc1_ = this.busStationPositionList[_loc4_];
               this.createSingleSpaceBus(_loc1_);
            }
            _loc4_++;
         }
      }
      
      public function getOtherBusStop(param1:Point) : Point
      {
         var _loc3_:Point = null;
         var _loc2_:Point = param1;
         this.shuffleBusStop();
         for each(_loc3_ in this.busStationPositionList)
         {
            if(!param1.equals(_loc3_))
            {
               _loc2_ = _loc3_;
            }
         }
         return _loc2_;
      }
      
      private function shuffleBusStop() : void
      {
         var _loc2_:int = 0;
         var _loc3_:Point = null;
         var _loc1_:Number = 0;
         while(_loc1_ < this.busStationPositionList.length)
         {
            _loc2_ = Math.floor(Math.random() * this.busStationPositionList.length);
            _loc3_ = this.busStationPositionList[_loc1_];
            this.busStationPositionList[_loc1_] = this.busStationPositionList[_loc2_];
            this.busStationPositionList[_loc2_] = _loc3_;
            _loc1_++;
         }
      }
      
      private function createSingleSpaceBus(param1:Point) : void
      {
         var _loc3_:Point = null;
         var _loc2_:GalaxyWorldObjectVO = new GalaxyWorldObjectVO();
         _loc2_.width = 1;
         _loc2_.height = 1;
         _loc2_.isoPos = param1;
         _loc3_ = this.getOtherBusStop(param1);
         var _loc4_:MovementComponent = new MovementComponent();
         _loc4_.x = param1.x;
         _loc4_.y = param1.y;
         _loc4_.targetPosition = _loc3_;
         _loc2_.addComponent(_loc4_);
         var _loc5_:SpeedComponent = new SpeedComponent();
         _loc5_.speed = 200;
         _loc2_.addComponent(_loc5_);
         var _loc6_:InteractiveAnimationComponent = new InteractiveAnimationComponent();
         _loc6_.isInteractive = false;
         _loc6_.frameRate = Constants_Basic.FRAME_RATE;
         _loc2_.addComponent(_loc6_);
         var _loc7_:StringComponent = new StringComponent();
         _loc2_.type = _loc7_.objectType = GalaxyWorldObjectCreator.GROUP_UNIT;
         _loc2_.name = _loc7_.objectName = "SpaceBus";
         _loc2_.group = _loc7_.objectGroup = GalaxyWorldObjectCreator.GROUP_UNIT;
         _loc2_.addComponent(_loc7_);
         this.isoWorld.addLevelElement(_loc2_);
      }
      
      public function get createNewStopForSecondary() : Boolean
      {
         var _loc1_:Boolean = Random.boolean(0.2);
         return this.countBusStations < this.maxSpaceBusStations && _loc1_;
      }
      
      public function set countBusStations(param1:int) : void
      {
         this._countBusStations = param1;
      }
      
      public function get countBusStations() : int
      {
         return this._countBusStations;
      }
      
      public function get maxSpaceBusStations() : int
      {
         return this._maxSpaceBusStations;
      }
      
      public function setMaxSpaceBusStations(param1:int) : void
      {
         this._maxSpaceBusStations = Math.floor(param1 / 2) + 1;
      }
      
      private function createSpaceCars() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Array = this.isoWorld.objectCollection.getObjectsByGroup(GalaxyWorldObjectCreator.GROUP_BUILDING);
         if(_loc1_)
         {
            _loc2_ = Math.min(_loc1_.length / 3,12);
         }
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            this.createSingleSpaceCar();
            _loc3_++;
         }
      }
      
      private function createSingleSpaceCar() : void
      {
         var _loc1_:GalaxyWorldObjectVO = new GalaxyWorldObjectVO();
         _loc1_.width = 1;
         _loc1_.height = 1;
         var _loc2_:Point = this.portPosition;
         _loc1_.isoPos = _loc2_;
         var _loc3_:MovementComponent = new MovementComponent();
         _loc3_.x = _loc2_.x;
         _loc3_.y = _loc2_.y;
         _loc3_.targetPosition = null;
         _loc1_.addComponent(_loc3_);
         var _loc4_:SpeedComponent = new SpeedComponent();
         _loc4_.speed = 500;
         _loc1_.addComponent(_loc4_);
         var _loc5_:InteractiveAnimationComponent = new InteractiveAnimationComponent();
         _loc5_.isInteractive = false;
         _loc5_.frameRate = Constants_Basic.FRAME_RATE;
         _loc1_.addComponent(_loc5_);
         var _loc6_:StringComponent = new StringComponent();
         _loc1_.type = _loc6_.objectType = GalaxyWorldObjectCreator.GROUP_UNIT;
         _loc1_.name = _loc6_.objectName = "SpaceCar";
         _loc1_.group = _loc6_.objectGroup = GalaxyWorldObjectCreator.GROUP_UNIT;
         _loc1_.addComponent(_loc6_);
         this.isoWorld.addLevelElement(_loc1_);
      }
      
      public function get portPosition() : Point
      {
         return this.SPACE_CAR_PORTAL_POSITIONS[Random.integer(0,this.SPACE_CAR_PORTAL_POSITIONS.length)];
      }
      
      override public function destroy() : void
      {
         GalaxyModel.gfxData.gfxAnimatedStateChangeSignal.remove(this.onAnimationStateChanged);
         super.destroy();
      }
      
      public function destroySpaceMovings() : void
      {
         var _loc3_:BasicUnit = null;
         var _loc4_:VisualElement = null;
         var _loc1_:Array = this.isoWorld.objectCollection.getObjectsByGroup(GalaxyWorldObjectCreator.GROUP_UNIT);
         var _loc2_:Array = [];
         for each(_loc3_ in _loc1_)
         {
            if(_loc3_ is SpaceBusUnitUnit || _loc3_ is SpaceCarUnitUnit)
            {
               _loc2_.push(_loc3_);
            }
         }
         for each(_loc4_ in _loc2_)
         {
            this.isoWorld.removeVisualElement(_loc4_);
         }
      }
      
      private function get isoWorld() : GalaxyIsoWorld
      {
         return GalaxyLayoutManager.getInstance().isoScreen.isoWorld;
      }
   }
}

