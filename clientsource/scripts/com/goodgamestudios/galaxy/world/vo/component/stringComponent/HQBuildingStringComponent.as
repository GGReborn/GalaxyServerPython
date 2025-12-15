package com.goodgamestudios.galaxy.world.vo.component.stringComponent
{
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.ingameuicomponents.iso.InfoTooltipBuilding;
   import com.goodgamestudios.galaxy.view.ingameuicomponents.iso.InfoTooltipHQBuilding;
   
   public class HQBuildingStringComponent extends BuildingStringComponent
   {
      
      public function HQBuildingStringComponent(param1:StringComponent)
      {
         super(param1);
      }
      
      override public function get getInfoToolTipName() : String
      {
         if(GalaxyModel.stationData.userShield.isShielded)
         {
            return InfoTooltipHQBuilding.NAME;
         }
         return InfoTooltipBuilding.NAME;
      }
   }
}

