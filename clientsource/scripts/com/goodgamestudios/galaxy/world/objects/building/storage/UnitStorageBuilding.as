package com.goodgamestudios.galaxy.world.objects.building.storage
{
   import com.goodgamestudios.galaxy.constants.Constants_Storage;
   import com.goodgamestudios.galaxy.world.vo.component.StorageComponent;
   
   public class UnitStorageBuilding extends StorageBuilding
   {
      
      public function UnitStorageBuilding()
      {
         super();
      }
      
      override public function get ringMenuState() : String
      {
         return Constants_Storage.UNIT + StorageComponent.TYPE;
      }
   }
}

