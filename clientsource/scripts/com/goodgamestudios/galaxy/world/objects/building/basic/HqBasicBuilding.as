package com.goodgamestudios.galaxy.world.objects.building.basic
{
   import com.goodgamestudios.basic.EnvGlobalsHandler;
   import com.goodgamestudios.basic.model.BasicModel;
   import com.goodgamestudios.galaxy.constants.shared.BaseType;
   import com.goodgamestudios.galaxy.factories.GalaxyWorldObjectCreator;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.world.GalaxyIsoCamera;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.BattleActionComponent;
   import com.goodgamestudios.galaxy.world.vo.component.HealthComponent;
   import com.goodgamestudios.galaxy.world.vo.component.HqComponent;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.PveHqBuildingStringComponent;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.StringComponent;
   import com.goodgamestudios.galaxy.world.vo.notification.HQDestroyedNotificationVO;
   import com.goodgamestudios.isocore.objects.IsoObject;
   import com.goodgamestudios.isocore.vo.VisualVO;
   import com.goodgamestudios.rendering.container.BitmapClipContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.utils.getDefinitionByName;
   
   public class HqBasicBuilding extends BasicBuilding
   {
      
      private var eventLayer:Sprite;
      
      protected var tubeLeftLayer:Sprite;
      
      protected var tubeRightLayer:Sprite;
      
      protected var shieldLayer:Sprite;
      
      private const HQ_Billboard_CLASS:String = "HQ_Billboard_1";
      
      private var billboardAssets:Array;
      
      public function HqBasicBuilding()
      {
         super();
      }
      
      override protected function initLayer() : void
      {
         super.initLayer();
         this.eventLayer = new Sprite();
         disp.addChild(this.eventLayer);
      }
      
      override protected function addEventListener() : void
      {
         super.addEventListener();
         if(GalaxyModel.stationData.stationType != BaseType.PVE)
         {
            GalaxyModel.stationData.userShield.shieldChangeSignal.add(this.onChangeShield);
            GalaxyModel.stationData.stationInfo.shieldLapsedSignal.add(this.onChangeShield);
         }
         if(GalaxyModel.stationData.isMainStation)
         {
            GalaxyModel.ingameEventData.eventStartedSignal.add(this.onEventChanged);
            GalaxyModel.ingameEventData.eventFinishedSignal.add(this.onEventChanged);
         }
      }
      
      override protected function removeEventListener() : void
      {
         super.removeEventListener();
         if(GalaxyModel.stationData.stationType != BaseType.PVE)
         {
            GalaxyModel.stationData.userShield.shieldChangeSignal.remove(this.onChangeShield);
            GalaxyModel.stationData.stationInfo.shieldLapsedSignal.remove(this.onChangeShield);
         }
         if(GalaxyModel.stationData.isMainStation)
         {
            GalaxyModel.ingameEventData.eventStartedSignal.remove(this.onEventChanged);
            GalaxyModel.ingameEventData.eventFinishedSignal.remove(this.onEventChanged);
         }
      }
      
      override protected function initVisualRep() : void
      {
         var _loc1_:StringComponent = null;
         if(GalaxyModel.stationData.stationType == BaseType.PVE)
         {
            _loc1_ = worldObjectVO.getComponent(StringComponent.TYPE) as StringComponent;
            worldObjectVO.composite.addUnique(GalaxyModel.worldObjectData.worldObjectCreator.stringComponentCreator.decorateComponent(_loc1_,PveHqBuildingStringComponent) as StringComponent);
         }
         super.initVisualRep();
         this.onEventChanged();
      }
      
      override protected function onValueObjectChange(param1:VisualVO) : void
      {
         super.onValueObjectChange(param1);
         tubeFrontLayer.visible = true;
         tubeBackLayer.visible = true;
      }
      
      private function onEventChanged(param1:int = 0) : void
      {
         var _loc2_:Vector.<GalaxyWorldObjectVO> = null;
         var _loc3_:String = null;
         this.deleteEventBillBoards();
         if(GalaxyModel.stationData.isMainStation)
         {
            if(GalaxyModel.ingameEventData.activ)
            {
               _loc2_ = GalaxyModel.ingameEventData.getIsoEventVos();
               if(_loc2_.length > 0)
               {
                  _loc3_ = EnvGlobalsHandler.globals.baseURL + "/" + ItemVersions.instance.getItemPath("IngameEventAssets");
                  BasicModel.basicLoaderData.appLoader.addSWFLoader(this.HQ_Billboard_CLASS,_loc3_,null,null,this.onIngameAventAssestComplete,true);
               }
            }
         }
      }
      
      private function onIngameAventAssestComplete() : void
      {
         var _loc4_:Class = null;
         var _loc5_:MovieClip = null;
         var _loc1_:int = int(GalaxyModel.ingameEventData.getIsoEventVos().length);
         var _loc2_:HqComponent = worldObjectVO.getComponent(HqComponent.TYPE) as HqComponent;
         var _loc3_:int = 0;
         while(_loc3_ < _loc1_)
         {
            _loc4_ = getDefinitionByName(this.HQ_Billboard_CLASS) as Class;
            _loc5_ = new _loc4_() as MovieClip;
            _loc5_.mouseChildren = false;
            _loc5_.useHandCursor = true;
            _loc5_.buttonMode = true;
            this.eventLayer.addChild(_loc5_);
            _loc5_.x = _loc2_.eventBillboardPositions[_loc3_].x;
            _loc5_.y = _loc2_.eventBillboardPositions[_loc3_].y;
            _loc5_.id = GalaxyModel.ingameEventData.getIsoEventVos()[_loc3_].objectID;
            _loc5_.addEventListener(MouseEvent.CLICK,this.onClickBillboard);
            this.billboardAssets.push(_loc5_);
            _loc3_++;
         }
      }
      
      protected function onClickBillboard(param1:MouseEvent) : void
      {
         var _loc2_:MovieClip = param1.target as MovieClip;
         var _loc3_:IsoObject = world.objectCollection.getIsoObjectById(_loc2_.id) as IsoObject;
         (galaxyIsoWorld.camera as GalaxyIsoCamera).tweenToIsoPos(new Point(_loc3_.x,_loc3_.y),1,1);
      }
      
      private function deleteEventBillBoards() : void
      {
         var _loc1_:MovieClip = null;
         for each(_loc1_ in this.billboardAssets)
         {
            _loc1_.removeEventListener(MouseEvent.CLICK,this.onClickBillboard);
            if(this.eventLayer.contains(_loc1_))
            {
               this.eventLayer.removeChild(_loc1_);
            }
            _loc1_ = null;
         }
         this.billboardAssets = new Array();
      }
      
      private function onChangeShield() : void
      {
         var _loc2_:String = null;
         var _loc1_:String = "Building_Basic_HqShield_Building";
         if(GalaxyModel.stationData.stationInfo.isShieldProtected)
         {
            _loc2_ = EnvGlobalsHandler.globals.baseURL + "/" + ItemVersions.instance.getItemPath(_loc1_);
            addAdditionalClip(this.shieldLayer,"shieldLayer",_loc2_,_loc1_,24,false,1,false);
         }
         else
         {
            removeAdditionalClipByClassName("shieldLayer",_loc1_);
         }
      }
      
      override protected function onBattleHPChange(param1:BattleActionComponent) : void
      {
         super.onBattleHPChange(param1);
         var _loc2_:HealthComponent = buildingVO.getComponent(HealthComponent.TYPE) as HealthComponent;
         if(_loc2_.isDeadByHitPoints)
         {
            this.addHQDestroyedNotofication();
         }
      }
      
      private function addHQDestroyedNotofication() : void
      {
         if(GalaxyModel.battleData.isPlayerObserver || GalaxyModel.tutorialData.active)
         {
            return;
         }
         var _loc1_:HQDestroyedNotificationVO = new HQDestroyedNotificationVO();
         _loc1_.isDefender = !GalaxyModel.battleData.isPlayerAttacker;
         _loc1_.x = visualObjectMiddlePoint.x;
         _loc1_.y = visualObjectMiddlePoint.y;
         world.addLevelElement(_loc1_);
      }
      
      override protected function addAdditionalClips() : void
      {
         if(GalaxyModel.stationData.stationType != BaseType.PVE)
         {
            this.onChangeShield();
         }
      }
      
      override protected function loadBuildingConnectionTubes() : void
      {
      }
      
      override protected function addObjectContainer() : void
      {
         frameworkBackLayer = new Sprite();
         disp.addChild(frameworkBackLayer);
         frameworkBackLayer.mouseChildren = false;
         frameworkBackLayer.mouseEnabled = false;
         tubeBackConnectionLayer = new Sprite();
         disp.addChild(tubeBackConnectionLayer);
         tubeBackLayer = new Sprite();
         disp.addChild(tubeBackLayer);
         this.tubeRightLayer = new Sprite();
         disp.addChild(this.tubeRightLayer);
         objectContainer = new BitmapClipContainer();
         disp.addChild(objectContainer.asDisplayObject());
         this.tubeLeftLayer = new Sprite();
         disp.addChild(this.tubeLeftLayer);
         tubeFrontLayer = new Sprite();
         disp.addChild(tubeFrontLayer);
         tubeFrontConnectionLayer = new Sprite();
         disp.addChild(tubeFrontConnectionLayer);
         frameworkFrontLayer = new Sprite();
         disp.addChild(frameworkFrontLayer);
         frameworkFrontLayer.mouseChildren = false;
         frameworkFrontLayer.mouseEnabled = false;
         this.shieldLayer = new Sprite();
         this.shieldLayer.mouseChildren = this.shieldLayer.mouseEnabled = false;
         disp.addChild(this.shieldLayer);
         createHitArea();
      }
      
      override public function get ringMenuState() : String
      {
         return GalaxyWorldObjectCreator.NAME_HQ;
      }
      
      override public function remove() : void
      {
         this.deleteEventBillBoards();
         super.remove();
      }
   }
}

