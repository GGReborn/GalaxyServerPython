package com.goodgamestudios.galaxy.world.objects.building.states
{
   import com.goodgamestudios.component.AComponent;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.world.objects.building.basic.BasicBuilding;
   import com.goodgamestudios.galaxy.world.objects.components.BuildingProgressBarComponent;
   import com.goodgamestudios.galaxy.world.vo.component.BuildComponent;
   import com.goodgamestudios.textfield.manager.GoodgameTextFieldManager;
   
   public class UpgradeStoppedBuildingState extends ABuildingState
   {
      
      public function UpgradeStoppedBuildingState(param1:BasicBuilding)
      {
         super(param1);
      }
      
      override public function init() : void
      {
         super.init();
         this.setValues();
         showBuildFrameWork();
      }
      
      override public function update(param1:AComponent) : void
      {
         super.update(param1);
         this.setValues();
      }
      
      private function setValues() : void
      {
         if(parentBuilding.hasRingMenu || !GalaxyModel.stationData.isUserStation)
         {
            return;
         }
         buildingBar = new BuildingProgressBarComponent(parentBuilding,parentBuilding.staticIconLayer);
         parentBuilding.buildingBar = buildingBar;
         var _loc1_:BuildComponent = parentBuilding.buildingVO.getComponent(BuildComponent.TYPE) as BuildComponent;
         buildingBar.update(_loc1_.stopTimeLeftInSeconds,_loc1_.stopInPercent);
         GoodgameTextFieldManager.getInstance().saveAndSetText((buildingBar as BuildingProgressBarComponent).progressInfo.txt_time,Constants_XML_Ids.UNITMENU_COPY_SLOT_STACK_WAITING);
         (buildingBar as BuildingProgressBarComponent).progressInfo.status.gotoAndStop(2);
      }
   }
}

