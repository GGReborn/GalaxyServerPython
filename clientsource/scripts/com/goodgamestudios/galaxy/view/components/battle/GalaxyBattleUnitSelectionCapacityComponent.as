package com.goodgamestudios.galaxy.view.components.battle
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.components.GalaxyFlashUIComponent;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   
   public class GalaxyBattleUnitSelectionCapacityComponent extends GalaxyFlashUIComponent implements IBattleSelectionCapacityComponent
   {
      
      public function GalaxyBattleUnitSelectionCapacityComponent(param1:DisplayObject)
      {
         super(param1);
         this.capacityComponent.visible = true;
         this.capacityComponent.mouseChildren = false;
         this.capacityComponent.toolTipText = Constants_XML_Ids.VALUES_TT_CAPACITY_PORTAL;
      }
      
      public function updateCapacity() : void
      {
         var _loc1_:int = GalaxyModel.battleData.portalCapacity;
         var _loc2_:int = _loc1_ - GalaxyModel.battleData.freeCapacity;
         textfieldManager.setText(this.capacityComponent.txt_capacity,_loc2_ + " / " + _loc1_);
         this.updateBar(_loc2_,_loc1_);
      }
      
      private function updateBar(param1:int, param2:int) : void
      {
         this.capacityComponent.mask_capacity.scaleX = param1 / param2;
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         if(locked)
         {
            return;
         }
         super.onClick(param1);
      }
      
      public function get capacityComponent() : BattleCapacityComponent
      {
         return disp as BattleCapacityComponent;
      }
   }
}

