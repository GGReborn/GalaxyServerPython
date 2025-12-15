package com.goodgamestudios.galaxy.factories.components
{
   import com.goodgamestudios.component.AComponent;
   import com.goodgamestudios.galaxy.model.components.basic.WodElementVO;
   import com.goodgamestudios.galaxy.world.vo.component.ProductionComponent;
   
   public class ProductionComponentCreator extends AComponentCreator
   {
      
      public function ProductionComponentCreator()
      {
         super();
      }
      
      override public function createComponent(param1:WodElementVO) : AComponent
      {
         var _loc2_:ProductionComponent = new ProductionComponent();
         _loc2_.production = parseInt(param1.xmlElement.attribute("production"));
         _loc2_.queueLimit = parseInt(param1.xmlElement.attribute("queueLimit"));
         _loc2_.resourceType = param1.name;
         return _loc2_;
      }
   }
}

