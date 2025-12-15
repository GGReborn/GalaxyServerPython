package com.goodgamestudios.galaxy.view.dialogs.building.properties
{
   import com.goodgamestudios.basic.view.BasicProperties;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   
   public class GalaxyBuildingRepairAllDialogProperties extends BasicProperties
   {
      
      public var isUpgradeRequest:Boolean = false;
      
      public var isInteractingRequest:Boolean = false;
      
      public var isFightRequest:Boolean = false;
      
      public var buildingVO:GalaxyWorldObjectVO = null;
      
      public var premiumCosts:Number = 0;
      
      public var isTechRepair:Boolean = false;
      
      public var isFactoryRepair:Boolean = false;
      
      public function GalaxyBuildingRepairAllDialogProperties()
      {
         super();
      }
   }
}

