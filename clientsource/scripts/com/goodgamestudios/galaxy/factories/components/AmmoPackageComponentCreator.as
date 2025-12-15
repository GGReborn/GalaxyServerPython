package com.goodgamestudios.galaxy.factories.components
{
   import com.goodgamestudios.component.AComponent;
   import com.goodgamestudios.galaxy.model.components.basic.WodElementVO;
   import com.goodgamestudios.galaxy.world.vo.component.AmmoPackageComponent;
   
   public class AmmoPackageComponentCreator extends AComponentCreator
   {
      
      public function AmmoPackageComponentCreator()
      {
         super();
      }
      
      override public function createComponent(param1:WodElementVO) : AComponent
      {
         var _loc2_:AmmoPackageComponent = new AmmoPackageComponent();
         _loc2_.ammunitionBaseID = parseInt(param1.xmlElement.attribute("ammunitionBaseID"));
         _loc2_.count = parseInt(param1.xmlElement.attribute("count"));
         return _loc2_;
      }
   }
}

