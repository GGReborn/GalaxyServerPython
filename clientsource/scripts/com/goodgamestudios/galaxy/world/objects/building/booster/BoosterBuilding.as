package com.goodgamestudios.galaxy.world.objects.building.booster
{
   import com.goodgamestudios.galaxy.factories.GalaxyWorldObjectCreator;
   import com.goodgamestudios.galaxy.world.objects.building.basic.BasicBuilding;
   
   public class BoosterBuilding extends BasicBuilding
   {
      
      public function BoosterBuilding()
      {
         super();
      }
      
      override public function get ringMenuState() : String
      {
         return GalaxyWorldObjectCreator.TYPE_BOOSTER;
      }
   }
}

