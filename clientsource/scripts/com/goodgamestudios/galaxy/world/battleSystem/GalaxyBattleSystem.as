package com.goodgamestudios.galaxy.world.battleSystem
{
   import com.goodgamestudios.galaxy.factories.GalaxyWorldObjectCreator;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.battle.vo.BattleActionFireVO;
   import com.goodgamestudios.galaxy.model.components.battle.vo.BattleActionHpVO;
   import com.goodgamestudios.galaxy.world.GalaxyIsoWorld;
   import com.goodgamestudios.galaxy.world.objects.GalaxyInteractiveFloorObject;
   import com.goodgamestudios.galaxy.world.objects.building.basic.BasicBuilding;
   import com.goodgamestudios.galaxy.world.objects.unit.unit.BasicUnit;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.AmmoComponent;
   import com.goodgamestudios.galaxy.world.vo.component.BuffComponent;
   import com.goodgamestudios.galaxy.world.vo.component.BuffComposite;
   import com.goodgamestudios.galaxy.world.vo.component.HealthComponent;
   import com.goodgamestudios.galaxy.world.vo.component.SpeedComponent;
   import com.goodgamestudios.galaxy.world.vo.drop.BasicDropVO;
   import com.goodgamestudios.galaxy.world.vo.notification.HonorNotificationVO;
   import com.goodgamestudios.galaxy.world.vo.notification.ResourceNotificationVO;
   import com.goodgamestudios.galaxy.world.vo.notification.TeaserHonorNotificationVO;
   import com.goodgamestudios.galaxy.world.vo.notification.XPNotificationVO;
   import com.goodgamestudios.isocore.vo.VisualVO;
   import flash.geom.Point;
   
   public class GalaxyBattleSystem
   {
      
      private var world:GalaxyIsoWorld;
      
      public function GalaxyBattleSystem(param1:GalaxyIsoWorld)
      {
         super();
         this.world = param1;
         GalaxyModel.battleData.buildingsInBattleStateSignal.add(this.setBuildingToBattleMode);
         GalaxyModel.battleData.battleDestroyAllBuildingsSignal.add(this.onBattleDestroyAllBuildings);
         GalaxyModel.battleData.moveUnitSignal.add(this.onMoveUnit);
         GalaxyModel.battleData.removeAllUnitsSignal.add(this.onRemoveAllUnits);
         GalaxyModel.battleData.changeNewUnitsSignal.add(this.onNewUnitInStation);
         GalaxyModel.battleData.fireStartSignal.add(this.onFireStarts);
         GalaxyModel.battleData.fireInstantSignal.add(this.onFireInstant);
         GalaxyModel.battleData.hpInstantSignal.add(this.onHpChangeInstant);
         GalaxyModel.battleData.updateUnitSpeedSignal.add(this.onUnitUpdateSpeed);
         GalaxyModel.battleData.battleXpChangeSignal.add(this.onBattleXpChange);
         GalaxyModel.battleData.battleResourceChangeSignal.add(this.onBattleChangeResources);
         GalaxyModel.battleData.battleHonoredItemDestroyed.add(this.onBattleChangeHonor);
         GalaxyModel.battleData.battleSplashDamageSignal.add(this.onBattleSplashDamage);
         GalaxyModel.battleData.battleBuffObjectSignal.add(this.onBattleBuffObject);
         GalaxyModel.battleData.battleDropItemSignal.add(this.onBattleDropItem);
      }
      
      private function setBuildingToBattleMode(param1:Boolean) : void
      {
         var _loc3_:BasicBuilding = null;
         var _loc2_:Array = this.world.objectCollection.getObjectsByGroup(GalaxyWorldObjectCreator.GROUP_BUILDING);
         for each(_loc3_ in _loc2_)
         {
            if(param1)
            {
               _loc3_.setState(BasicBuilding.BUILDINGSTATE_BATTLE);
            }
         }
      }
      
      private function onBattleDestroyAllBuildings() : void
      {
         var _loc2_:BasicBuilding = null;
         var _loc1_:Array = this.world.objectCollection.getObjectsByGroup(GalaxyWorldObjectCreator.GROUP_BUILDING);
         for each(_loc2_ in _loc1_)
         {
            _loc2_.forceDisplayDestroyed();
         }
      }
      
      private function onNewUnitInStation(param1:VisualVO) : void
      {
         this.addUnitsToStation(param1);
      }
      
      public function addUnitsToStation(param1:VisualVO) : void
      {
         this.world.addLevelElement(param1);
         this.world.objectCollection.handleObjectDependencies();
      }
      
      private function onRemoveAllUnits() : void
      {
         var _loc3_:BasicUnit = null;
         var _loc1_:Array = this.world.objectCollection.getObjectsByGroup(GalaxyWorldObjectCreator.GROUP_UNIT);
         if(!_loc1_)
         {
            return;
         }
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_.length)
         {
            _loc3_ = _loc1_[_loc2_] as BasicUnit;
            if(_loc3_.disp)
            {
               _loc3_.disp.visible = false;
            }
            _loc2_++;
         }
      }
      
      private function onMoveUnit(param1:VisualVO) : void
      {
         var _loc2_:BasicUnit = this.world.objectCollection.getObjectByGroupAndId(param1.group,param1.objectID) as BasicUnit;
         _loc2_.move();
      }
      
      private function onUnitUpdateSpeed(param1:Object) : void
      {
         var _loc2_:BasicUnit = this.world.objectCollection.getObjectByGroupAndId(GalaxyWorldObjectCreator.GROUP_UNIT,param1.OID) as BasicUnit;
         if(!_loc2_)
         {
            return;
         }
         var _loc3_:int = param1.S as int;
         var _loc4_:SpeedComponent = _loc2_.unitVO.getComponent(SpeedComponent.TYPE) as SpeedComponent;
         if(!_loc4_)
         {
            return;
         }
         _loc4_.speed = _loc3_;
         _loc2_.move();
      }
      
      private function onFireStarts(param1:BattleActionFireVO) : void
      {
         var _loc2_:GalaxyInteractiveFloorObject = this.world.objectCollection.getIsoObjectById(param1.attackerID) as GalaxyInteractiveFloorObject;
         var _loc3_:Point = _loc2_.visualObjectMiddlePoint;
         var _loc4_:GalaxyInteractiveFloorObject = this.world.objectCollection.getIsoObjectById(param1.targetID) as GalaxyInteractiveFloorObject;
         var _loc5_:Point = _loc4_.visualObjectMiddlePoint;
         var _loc6_:Number = _loc2_.objectRadian(_loc5_.x,_loc3_.x,_loc5_.y,_loc3_.y);
         _loc2_.rotate(_loc6_);
         var _loc7_:AmmoComponent = GalaxyModel.ammoData.getAmmoComponentbyWodId(param1.ammoBaseId) as AmmoComponent;
         param1.attackerPosition = _loc3_;
         param1.targetPosition = _loc5_;
         param1.ammo = _loc7_;
         _loc2_.fire(param1);
         if(param1.effectedTargetBattleActionHpVO != null)
         {
            _loc4_.processWeaponImpact(param1);
         }
      }
      
      private function onFireInstant(param1:BattleActionFireVO) : void
      {
         var _loc2_:GalaxyInteractiveFloorObject = this.world.objectCollection.getIsoObjectById(param1.targetID) as GalaxyInteractiveFloorObject;
         var _loc3_:HealthComponent = _loc2_.worldObjectVO.getComponent(HealthComponent.TYPE) as HealthComponent;
         _loc3_.updateHitpoints = param1.effectedTargetBattleActionHpVO.hp;
      }
      
      private function onHpChangeInstant(param1:BattleActionHpVO) : void
      {
         var _loc2_:GalaxyInteractiveFloorObject = this.world.objectCollection.getIsoObjectById(param1.objectID) as GalaxyInteractiveFloorObject;
         var _loc3_:HealthComponent = _loc2_.worldObjectVO.getComponent(HealthComponent.TYPE) as HealthComponent;
         _loc3_.updateHitpoints = param1.hp;
      }
      
      private function onBattleSplashDamage(param1:Object) : void
      {
      }
      
      private function onBattleBuffObject(param1:Object) : void
      {
         var _loc7_:BuffComposite = null;
         var _loc2_:int = int(param1.ID);
         var _loc3_:int = int(param1.T);
         var _loc4_:int = int(param1.D);
         var _loc5_:GalaxyInteractiveFloorObject = this.world.objectCollection.getIsoObjectById(_loc2_) as GalaxyInteractiveFloorObject;
         var _loc6_:GalaxyWorldObjectVO = _loc5_.worldObjectVO;
         _loc7_ = _loc6_.getComponent(BuffComposite.TYPE) as BuffComposite;
         if(!_loc7_)
         {
            _loc7_ = new BuffComposite();
            _loc6_.addComponent(_loc7_);
         }
         var _loc8_:BuffComponent = new BuffComponent();
         _loc8_.buffType = _loc3_;
         _loc8_.buffDuration = _loc4_;
         _loc7_.add(_loc8_);
      }
      
      private function onBattleDropItem(param1:Object) : void
      {
         var _loc2_:BasicDropVO = new BasicDropVO();
         _loc2_.dropWodId = param1.WID;
         var _loc3_:GalaxyInteractiveFloorObject = this.world.objectCollection.getIsoObjectById(param1.OID) as GalaxyInteractiveFloorObject;
         var _loc4_:Point = this.gridPosToPixelPosPoint(_loc3_.getCenterPos().x,_loc3_.getCenterPos().y);
         _loc2_.x = _loc4_.x;
         _loc2_.y = _loc4_.y;
         this.world.addLevelElement(_loc2_);
      }
      
      private function gridPosToPixelPosPoint(param1:Number, param2:Number) : Point
      {
         return this.world.map.grid.gridPosToPixelPos(new Point(param1,param2));
      }
      
      private function onBattleXpChange(param1:Array) : void
      {
         if(param1 == null || param1.length == 0)
         {
            return;
         }
         var _loc2_:int = int(param1[0]);
         var _loc3_:int = int(param1[1]);
         var _loc4_:GalaxyInteractiveFloorObject = this.world.objectCollection.getObjectByGroupAndId(GalaxyWorldObjectCreator.GROUP_BUILDING,_loc3_) as GalaxyInteractiveFloorObject;
         var _loc5_:XPNotificationVO = new XPNotificationVO();
         _loc5_.xp = _loc2_;
         _loc5_.x = _loc4_.worldObjectVO.x + _loc4_.worldObjectVO.width / 2;
         _loc5_.y = _loc4_.worldObjectVO.y + _loc4_.worldObjectVO.height / 2;
         this.world.addLevelElement(_loc5_);
      }
      
      private function onBattleChangeResources(param1:Object) : void
      {
         var _loc2_:int = int(param1.A);
         var _loc3_:int = int(param1.ID);
         var _loc4_:String = param1.T;
         var _loc5_:GalaxyInteractiveFloorObject = this.world.objectCollection.getObjectByGroupAndId(GalaxyWorldObjectCreator.GROUP_BUILDING,_loc3_) as GalaxyInteractiveFloorObject;
         var _loc6_:ResourceNotificationVO = new ResourceNotificationVO();
         _loc6_.amount = _loc2_;
         _loc6_.resourceType = _loc4_;
         _loc6_.x = _loc5_.worldObjectVO.x + _loc5_.worldObjectVO.width / 2;
         _loc6_.y = _loc5_.worldObjectVO.y + _loc5_.worldObjectVO.height / 2;
         this.world.addLevelElement(_loc6_);
      }
      
      private function onBattleChangeHonor(param1:int) : void
      {
         var _loc2_:* = Math.random() <= 0.25;
         var _loc3_:GalaxyInteractiveFloorObject = this.world.objectCollection.getIsoObjectById(param1) as GalaxyInteractiveFloorObject;
         var _loc4_:GalaxyWorldObjectVO = _loc3_.getVisualVO() as GalaxyWorldObjectVO;
         if(_loc2_)
         {
            this.addTeaserNotification(_loc4_);
         }
         else
         {
            this.addHonorNotification(_loc4_);
         }
      }
      
      private function addHonorNotification(param1:GalaxyWorldObjectVO) : void
      {
         var _loc2_:HonorNotificationVO = new HonorNotificationVO();
         _loc2_.x = param1.x + param1.width / 2;
         _loc2_.y = param1.y + param1.height / 2;
         this.world.addLevelElement(_loc2_);
      }
      
      private function addTeaserNotification(param1:GalaxyWorldObjectVO) : void
      {
         var _loc2_:TeaserHonorNotificationVO = new TeaserHonorNotificationVO();
         _loc2_.x = param1.x + param1.width / 2;
         _loc2_.y = param1.y + param1.height / 2;
         this.world.addLevelElement(_loc2_);
      }
      
      public function destroy() : void
      {
         GalaxyModel.battleData.buildingsInBattleStateSignal.remove(this.setBuildingToBattleMode);
         GalaxyModel.battleData.moveUnitSignal.remove(this.onMoveUnit);
         GalaxyModel.battleData.changeNewUnitsSignal.remove(this.onNewUnitInStation);
         GalaxyModel.battleData.fireStartSignal.remove(this.onFireStarts);
         GalaxyModel.battleData.fireInstantSignal.remove(this.onFireInstant);
         GalaxyModel.battleData.hpInstantSignal.remove(this.onHpChangeInstant);
         GalaxyModel.battleData.updateUnitSpeedSignal.remove(this.onUnitUpdateSpeed);
         GalaxyModel.battleData.battleXpChangeSignal.remove(this.onBattleXpChange);
         GalaxyModel.battleData.battleResourceChangeSignal.remove(this.onBattleChangeResources);
         GalaxyModel.battleData.battleHonoredItemDestroyed.remove(this.onBattleChangeHonor);
         GalaxyModel.battleData.battleSplashDamageSignal.remove(this.onBattleSplashDamage);
         GalaxyModel.battleData.battleBuffObjectSignal.remove(this.onBattleBuffObject);
         GalaxyModel.battleData.battleDropItemSignal.remove(this.onBattleDropItem);
         GalaxyModel.battleData.removeAllUnitsSignal.remove(this.onRemoveAllUnits);
         GalaxyModel.battleData.battleDestroyAllBuildingsSignal.remove(this.onBattleDestroyAllBuildings);
      }
   }
}

