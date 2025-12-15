package com.goodgamestudios.galaxy.view.battleplacementtool
{
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.world.GalaxyIsoWorld;
   
   public class GalaxyBattlePlacementToolManager
   {
      
      private var placementTool:IBattlePlacementTool;
      
      private var _isoWorld:GalaxyIsoWorld;
      
      public function GalaxyBattlePlacementToolManager(param1:GalaxyIsoWorld)
      {
         super();
         this.initManager();
         this._isoWorld = param1;
      }
      
      public function initManager() : void
      {
         GalaxyModel.battleData.battleStartSignal.addOnce(this.onBattleStart);
         GalaxyModel.battleData.battleEndSignal.addOnce(this.onBattleFinish);
         GalaxyModel.battleData.changeCurrentWeaponCategorySignal.add(this.onChangeCategory);
         GalaxyModel.battleData.battleUseWeaponSignal.add(this.onUseWeapon);
      }
      
      private function onBattleStart() : void
      {
         if(GalaxyModel.stationData.isUserStation)
         {
            return;
         }
         this.createUnitPlacementTool();
      }
      
      public function createUnitPlacementTool() : void
      {
         this.placementTool = new GalaxyBattleUnitPlacementTool(new BattleUnitPlacementTool(),this._isoWorld);
         this.placementTool.hide();
      }
      
      public function createWeapaonPlacementTool() : void
      {
         this.placementTool = new GalaxyBattleDistanceWeaponPlacementTool(new BattleDistanceWeaponPlacementTool(),this._isoWorld);
         this.placementTool.hide();
      }
      
      private function onChangeCategory() : void
      {
         this.destroyTool();
         var _loc1_:String = GalaxyModel.battleData.currentWeaponCategory;
         if(_loc1_ == Constants_Basic.UNIT_CATEGORY_UNIT)
         {
            this.createUnitPlacementTool();
         }
         else if(_loc1_ == Constants_Basic.UNIT_CATEGORY_RANGED_WEAPON)
         {
            this.createWeapaonPlacementTool();
         }
      }
      
      private function destroyTool() : void
      {
         if(this.placementTool)
         {
            this.placementTool.destroy();
            this.placementTool = null;
         }
      }
      
      private function onBattleFinish() : void
      {
         this.destroyTool();
      }
      
      private function onUseWeapon(param1:int) : void
      {
         GalaxyModel.battleData.deselectDistanceWeapon();
      }
      
      public function onMouseLeave() : void
      {
         if(!this.placementTool)
         {
            return;
         }
         this.placementTool.hide();
      }
      
      public function onMouseMove(param1:Number, param2:Number) : void
      {
         if(!this.placementTool)
         {
            return;
         }
         this.placementTool.placeTool(param1,param2);
      }
      
      public function destroy() : void
      {
         this.destroyTool();
         GalaxyModel.battleData.battleStartSignal.remove(this.onBattleStart);
         GalaxyModel.battleData.battleEndSignal.remove(this.onBattleFinish);
         GalaxyModel.battleData.changeCurrentWeaponCategorySignal.remove(this.onChangeCategory);
         GalaxyModel.battleData.battleUseWeaponSignal.remove(this.onUseWeapon);
      }
   }
}

