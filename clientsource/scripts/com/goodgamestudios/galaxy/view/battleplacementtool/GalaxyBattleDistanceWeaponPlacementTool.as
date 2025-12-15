package com.goodgamestudios.galaxy.view.battleplacementtool
{
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.constants.Constants_Damage_Type;
   import com.goodgamestudios.galaxy.factories.GalaxyWorldObjectCreator;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.world.GalaxyIsoWorld;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.SizeComponent;
   import com.goodgamestudios.isocore.objects.IsoObject;
   import flash.display.DisplayObject;
   import flash.filters.GlowFilter;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class GalaxyBattleDistanceWeaponPlacementTool extends AbstractPlacementTool
   {
      
      private const CLICK_TIME_TOLERANCE:int = 250;
      
      public function GalaxyBattleDistanceWeaponPlacementTool(param1:DisplayObject, param2:GalaxyIsoWorld)
      {
         super(param1,param2);
      }
      
      override public function addEventsOnShow() : void
      {
         GalaxyModel.battleData.changeSelectedSignal.add(this.build);
         super.addEventsOnShow();
      }
      
      override public function removeEventsOnHide() : void
      {
         GalaxyModel.battleData.changeSelectedSignal.remove(this.build);
         super.removeEventsOnHide();
      }
      
      override protected function build() : void
      {
         if(GalaxyModel.battleData.hasDistanceWeaponSelected)
         {
            tool.visible = true;
            this.scaleTool();
            this.computeState();
         }
         else
         {
            tool.visible = false;
         }
      }
      
      override public function updateContent() : void
      {
         if(isVisible())
         {
            if(GalaxyModel.battleData.hasDistanceWeaponSelected)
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
      
      override protected function onCustomClick() : void
      {
         if(locked)
         {
            return;
         }
         var _loc1_:Point = new Point(isoWorld.worldLayer.mouseX,isoWorld.worldLayer.mouseY);
         var _loc2_:Point = isoWorld.map.grid.pixelPosToGridPos(_loc1_);
         isoWorld.isoWorldUseWeaponSignal.signal(_loc2_);
      }
      
      override protected function computeState() : void
      {
         var _loc7_:Array = null;
         var _loc8_:IsoObject = null;
         var _loc9_:Rectangle = null;
         var _loc1_:int = GalaxyModel.battleData.selectedDistanceWeapon;
         var _loc2_:GalaxyWorldObjectVO = GalaxyModel.worldObjectData.createVObyWOD(_loc1_) as GalaxyWorldObjectVO;
         var _loc3_:String = _loc2_.type;
         var _loc4_:SizeComponent = _loc2_.getComponent(SizeComponent.TYPE) as SizeComponent;
         var _loc5_:int = GalaxyModel.globalInventory.getInventoryAmountByWodId(_loc1_);
         unlocked();
         if(GalaxyModel.battleData.distanceWeaponCharge < _loc4_.size || _loc5_ == 0)
         {
            lock();
            _loc2_.destroy();
            return;
         }
         var _loc6_:Number = int.MAX_VALUE;
         if(_loc3_ == Constants_Damage_Type.DAMAGE)
         {
            _loc7_ = isoWorld.objectCollection.getObjectsByGroup(GalaxyWorldObjectCreator.GROUP_BUILDING);
         }
         else if(_loc3_ == Constants_Damage_Type.HEAL)
         {
            _loc7_ = isoWorld.objectCollection.getObjectsByGroup(GalaxyWorldObjectCreator.GROUP_UNIT);
         }
         for each(_loc8_ in _loc7_)
         {
            _loc9_ = _loc8_.getRect();
            _loc9_.x += 0.5;
            _loc9_.y -= 0.5;
            if(circleRectIntersects(cursorIsoPixelPos(),_loc6_ / 2,_loc9_))
            {
               this.addHighlight();
               _loc2_.destroy();
               return;
            }
         }
         this.removeHighlight();
         _loc2_.destroy();
      }
      
      protected function addHighlight() : void
      {
         tool.filters = [new GlowFilter(16773120)];
      }
      
      protected function removeHighlight() : void
      {
         tool.filters = [];
      }
      
      private function scaleTool() : void
      {
         var _loc1_:int = GalaxyModel.battleData.selectedDistanceWeapon;
         var _loc2_:GalaxyWorldObjectVO = GalaxyModel.worldObjectData.createVObyWOD(_loc1_) as GalaxyWorldObjectVO;
         var _loc3_:Number = 10;
         this.customTool.scaleX = this.customTool.scaleY = _loc3_ / Constants_Basic.TILE_TO_COMBAT_SIZE;
      }
      
      private function get customTool() : BattleDistanceWeaponPlacementTool
      {
         return disp as BattleDistanceWeaponPlacementTool;
      }
   }
}

