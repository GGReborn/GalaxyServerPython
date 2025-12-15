package com.goodgamestudios.galaxy.view.components.battle
{
   import com.goodgamestudios.galaxy.constants.shared.SharedBalancing;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.components.GalaxyFlashUIComponent;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   
   public class GalaxyBattleDistanceWeaponSelectionSlotComponent extends GalaxyFlashUIComponent implements IBattleSelectionCapacityComponent
   {
      
      public function GalaxyBattleDistanceWeaponSelectionSlotComponent(param1:DisplayObject)
      {
         super(param1);
         param1.visible = true;
      }
      
      override public function show() : void
      {
         super.show();
         this.onChangeCharge(GalaxyModel.battleData.distanceWeaponCharge);
         this.updateCapacity();
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         GalaxyModel.battleData.battleChangeChargeSignal.add(this.onChangeCharge);
      }
      
      override public function removeEventsOnHide() : void
      {
         super.removeEventsOnHide();
         GalaxyModel.battleData.battleChangeChargeSignal.remove(this.onChangeCharge);
      }
      
      private function onChangeCharge(param1:int) : void
      {
         this.slotComponent.mask_capacity.scaleX = Math.min(1,param1 / (SharedBalancing.BATTLE_WEAPONLOAD * SharedBalancing.BATTLE_WEAPONLOAD_COUNT));
         textfieldManager.setText(this.slotComponent.txt_charge,param1.toString());
      }
      
      public function updateCapacity() : void
      {
         var _loc1_:GalaxyWorldObjectVO = null;
         if(GalaxyModel.battleData.hasDistanceWeaponSelected)
         {
            _loc1_ = GalaxyModel.distanceWeaponData.getWeaponById(GalaxyModel.battleData.selectedDistanceWeapon);
            this.slotComponent.btn_deselect.visible = true;
         }
         else
         {
            this.slotComponent.btn_deselect.visible = false;
         }
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         if(locked)
         {
            return;
         }
         super.onClick(param1);
         switch(param1.target)
         {
            case this.slotComponent.btn_deselect:
               GalaxyModel.battleData.deselectDistanceWeapon();
         }
      }
      
      public function get slotComponent() : BattleSlotComponent
      {
         return disp as BattleSlotComponent;
      }
   }
}

