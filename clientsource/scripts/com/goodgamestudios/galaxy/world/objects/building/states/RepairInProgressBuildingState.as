package com.goodgamestudios.galaxy.world.objects.building.states
{
   import com.goodgamestudios.component.AComponent;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.world.objects.building.basic.BasicBuilding;
   import com.goodgamestudios.galaxy.world.objects.components.RepairProgressBarComponent;
   import com.goodgamestudios.galaxy.world.vo.component.BuildComponent;
   
   public class RepairInProgressBuildingState extends ABuildingState
   {
      
      public function RepairInProgressBuildingState(param1:BasicBuilding)
      {
         super(param1);
      }
      
      override public function update(param1:AComponent) : void
      {
         if(parentBuilding.hasRingMenu || !GalaxyModel.stationData.isUserStation)
         {
            return;
         }
         super.update(param1);
         if(!parentBuilding.buildingBar)
         {
            buildingBar = new RepairProgressBarComponent(parentBuilding,parentBuilding.staticIconLayer);
            parentBuilding.buildingBar = buildingBar;
         }
         var _loc2_:BuildComponent = param1 as BuildComponent;
         buildingBar.update(_loc2_.progressTimeLeftInSeconds,_loc2_.progressInPercent);
      }
   }
}

