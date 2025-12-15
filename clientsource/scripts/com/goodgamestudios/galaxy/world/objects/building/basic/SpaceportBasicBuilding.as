package com.goodgamestudios.galaxy.world.objects.building.basic
{
   import com.goodgamestudios.galaxy.factories.GalaxyWorldObjectCreator;
   
   public class SpaceportBasicBuilding extends BasicBuilding
   {
      
      public function SpaceportBasicBuilding()
      {
         super();
      }
      
      override public function get ringMenuState() : String
      {
         return GalaxyWorldObjectCreator.NAME_SPACEPORT;
      }
   }
}

