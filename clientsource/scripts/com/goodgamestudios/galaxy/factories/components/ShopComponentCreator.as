package com.goodgamestudios.galaxy.factories.components
{
   import com.goodgamestudios.component.AComponent;
   import com.goodgamestudios.galaxy.model.components.basic.WodElementVO;
   import com.goodgamestudios.galaxy.world.vo.component.ShopComponent;
   
   public class ShopComponentCreator extends AComponentCreator
   {
      
      public function ShopComponentCreator()
      {
         super();
      }
      
      override public function createComponent(param1:WodElementVO) : AComponent
      {
         var _loc2_:ShopComponent = new ShopComponent();
         _loc2_.costTitan = parseInt(param1.xmlElement.attribute("costTitanium"));
         _loc2_.costSilicon = parseInt(param1.xmlElement.attribute("costSilicon"));
         _loc2_.costEnergy = parseInt(param1.xmlElement.attribute("costEnergy"));
         _loc2_.costPremium = parseInt(param1.xmlElement.attribute("costDarkmatter"));
         _loc2_.costPopulation = parseInt(param1.xmlElement.attribute("costPopulation"));
         _loc2_.costPopulationUpgrade = parseInt(param1.xmlElement.attribute("costPopulationUpgrade"));
         _loc2_.shopCategory = param1.xmlElement.attribute("shopcategory");
         _loc2_.requiredHqRank = parseInt(param1.xmlElement.attribute("hqRank"));
         _loc2_.requiredTechRank = parseInt(param1.xmlElement.attribute("techRank"));
         _loc2_.requiredLevel = parseInt(param1.xmlElement.attribute("requiredLevel"));
         _loc2_.sortId = parseInt(param1.xmlElement.attribute("sortID"));
         return _loc2_;
      }
   }
}

