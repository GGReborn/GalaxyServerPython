package com.goodgamestudios.galaxy.world.objects.building.production
{
   import com.goodgamestudios.galaxy.constants.Constants_Resources;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.world.vo.component.ProductionComponent;
   
   public class PopulationProductionBuilding extends ProductionBuilding
   {
      
      public function PopulationProductionBuilding()
      {
         super();
      }
      
      override protected function showRingMenu() : void
      {
         if(!GalaxyModel.tutorialData.active)
         {
            super.showRingMenu();
         }
      }
      
      override public function get ringMenuState() : String
      {
         return Constants_Resources.POPULATION + ProductionComponent.TYPE;
      }
   }
}

