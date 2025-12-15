package com.goodgamestudios.galaxy.view.battleplacementtool
{
   import com.goodgamestudios.galaxy.constants.shared.SharedBalancing;
   import com.goodgamestudios.galaxy.factories.GalaxyWorldObjectCreator;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.world.GalaxyIsoWorld;
   import com.goodgamestudios.galaxy.world.objects.building.basic.BasicBuilding;
   import com.goodgamestudios.galaxy.world.vo.component.HealthComponent;
   import com.goodgamestudios.isocore.vo.VisualVO;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.filters.GlowFilter;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.text.TextFieldAutoSize;
   
   public class GalaxyBattleUnitPlacementTool extends AbstractPlacementTool
   {
      
      private const CLICK_TIME_TOLERANCE:int = 250;
      
      private var outerRingSprite:Sprite = new Sprite();
      
      private var collidedBuildings:Array = [];
      
      public function GalaxyBattleUnitPlacementTool(param1:DisplayObject, param2:GalaxyIsoWorld)
      {
         super(param1,param2);
         this.customTool.txt_status.autoSize = TextFieldAutoSize.LEFT;
         this.customTool.addChild(this.outerRingSprite);
      }
      
      override public function addEventsOnInit() : void
      {
         super.addEventsOnInit();
         this.customTool.addEventListener(Event.ENTER_FRAME,this.onEnterFrame);
         GalaxyModel.battleData.invalidPositionSignal.add(this.onInvalidPosition);
      }
      
      override public function removeEventsOnDestroy() : void
      {
         this.customTool.removeEventListener(Event.ENTER_FRAME,this.onEnterFrame);
         GalaxyModel.battleData.invalidPositionSignal.remove(this.onInvalidPosition);
         super.removeEventsOnDestroy();
      }
      
      protected function onEnterFrame(param1:Event) : void
      {
         this.updateContent();
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         GalaxyModel.battleData.changeNewUnitsSignal.add(this.onNewUnit);
         GalaxyModel.battleData.changeSelectedSignal.add(this.build);
      }
      
      override public function removeEventsOnHide() : void
      {
         super.removeEventsOnHide();
         GalaxyModel.battleData.changeNewUnitsSignal.remove(this.onNewUnit);
         GalaxyModel.battleData.changeSelectedSignal.remove(this.build);
      }
      
      private function onNewUnit(param1:VisualVO) : void
      {
         this.build();
      }
      
      override public function updateContent() : void
      {
         if(isVisible())
         {
            if(GalaxyModel.battleData.unitsSelectedSize > 0)
            {
               this.computeState();
            }
         }
         else
         {
            show();
            this.build();
         }
      }
      
      override protected function computeState() : void
      {
         var _loc4_:BasicBuilding = null;
         var _loc5_:BasicBuilding = null;
         var _loc6_:BasicBuilding = null;
         var _loc7_:int = 0;
         var _loc8_:HealthComponent = null;
         var _loc9_:Rectangle = null;
         var _loc10_:int = 0;
         var _loc1_:Boolean = false;
         var _loc2_:Array = [];
         var _loc3_:Array = this.getBuildingsInRange();
         for each(_loc4_ in _loc3_)
         {
            _loc8_ = _loc4_.buildingVO.getComponent(HealthComponent.TYPE) as HealthComponent;
            if(_loc8_)
            {
               if(_loc8_.isDeadByHitPoints)
               {
                  continue;
               }
            }
            _loc9_ = _loc4_.getRect();
            if(circleRectIntersects(cursorIsoPixelPos(),SharedBalancing.BATTLE_BUILDINGDISTANCE_RADIUS,_loc9_))
            {
               _loc4_.drawBattleHitArea();
               _loc1_ = true;
               _loc2_.push(_loc4_);
            }
         }
         _loc7_ = 0;
         while(_loc7_ < _loc2_.length)
         {
            _loc5_ = _loc2_[_loc7_];
            _loc10_ = 0;
            while(_loc10_ < this.collidedBuildings.length)
            {
               _loc6_ = this.collidedBuildings[_loc10_];
               if(_loc6_.objectID == _loc5_.objectID)
               {
                  this.collidedBuildings.splice(_loc10_,1);
               }
               _loc10_++;
            }
            _loc7_++;
         }
         for each(_loc6_ in this.collidedBuildings)
         {
            _loc6_.removeBattleHitArea();
         }
         this.collidedBuildings = _loc2_;
         _loc2_ = [];
         if(_loc1_)
         {
            this.disable();
         }
         else
         {
            this.enable();
         }
      }
      
      private function getBuildingsInRange() : Array
      {
         var _loc5_:BasicBuilding = null;
         var _loc6_:HealthComponent = null;
         var _loc7_:Rectangle = null;
         var _loc1_:Array = [];
         var _loc2_:Array = isoWorld.objectCollection.getObjectsByGroup(GalaxyWorldObjectCreator.GROUP_BUILDING);
         var _loc3_:Point = cursorIsoPixelPos();
         var _loc4_:Rectangle = new Rectangle(_loc3_.x - SharedBalancing.BATTLE_BUILDINGDISTANCE_RADIUS,_loc3_.y - SharedBalancing.BATTLE_BUILDINGDISTANCE_RADIUS,SharedBalancing.BATTLE_BUILDINGDISTANCE_RADIUS * 2,SharedBalancing.BATTLE_BUILDINGDISTANCE_RADIUS * 2);
         for each(_loc5_ in _loc2_)
         {
            _loc6_ = _loc5_.buildingVO.getComponent(HealthComponent.TYPE) as HealthComponent;
            if(_loc6_)
            {
               if(_loc6_.isDeadByHitPoints)
               {
                  continue;
               }
            }
            _loc7_ = _loc5_.getRect();
            if(_loc4_.x + _loc4_.width >= _loc7_.x)
            {
               if(_loc4_.x <= _loc7_.x + _loc7_.width)
               {
                  if(_loc4_.y + _loc4_.height >= _loc7_.y)
                  {
                     if(_loc4_.y <= _loc7_.y + _loc7_.height)
                     {
                        _loc1_.push(_loc5_);
                     }
                  }
               }
            }
         }
         return _loc1_;
      }
      
      override protected function build() : void
      {
         var _loc1_:int = GalaxyModel.battleData.unitsSelectedSize;
         if(_loc1_ == 0)
         {
            tool.visible = false;
            return;
         }
         tool.visible = true;
      }
      
      private function onInvalidPosition() : void
      {
         this.disable();
         show();
      }
      
      override protected function onCustomClick() : void
      {
         if(locked)
         {
            return;
         }
         this.disable();
         var _loc1_:Point = new Point(isoWorld.worldLayer.mouseX,isoWorld.worldLayer.mouseY);
         var _loc2_:Number = (2 * _loc1_.y - _loc1_.x) / 2;
         var _loc3_:Number = _loc1_.x + _loc2_;
         _loc2_ /= isoWorld.map.grid.tileW;
         _loc3_ = _loc3_ / isoWorld.map.grid.tileW - 1;
         var _loc4_:Point = new Point(_loc3_,_loc2_);
         isoWorld.isoWorldPlaceUnitsSignal.signal(_loc4_);
         hide();
      }
      
      override protected function enable() : void
      {
         this.outerRingSprite.graphics.clear();
         this.outerRingSprite.filters = [];
         this.outerRingSprite.graphics.lineStyle(1,5238121);
         this.outerRingSprite.graphics.drawEllipse(-170,-85,340,170);
         this.outerRingSprite.filters = [new GlowFilter(5238121,1,6,6,1)];
         tool.gotoAndStop(1);
         super.enable();
      }
      
      override protected function disable() : void
      {
         this.outerRingSprite.graphics.clear();
         this.outerRingSprite.filters = [];
         this.outerRingSprite.graphics.lineStyle(1,16711767);
         this.outerRingSprite.graphics.drawEllipse(-170,-85,340,170);
         this.outerRingSprite.filters = [new GlowFilter(16711767,1,6,6,1)];
         super.show();
         tool.gotoAndStop(2);
         super.disable();
      }
      
      private function get customTool() : BattleUnitPlacementTool
      {
         return disp as BattleUnitPlacementTool;
      }
   }
}

