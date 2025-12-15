package com.goodgamestudios.galaxy.factories.components
{
   import com.goodgamestudios.component.AComponent;
   import com.goodgamestudios.galaxy.model.components.basic.WodElementVO;
   import com.goodgamestudios.galaxy.world.vo.component.TransportCapacityComponent;
   
   public class TransportCapacityComponentCreator extends AComponentCreator
   {
      
      public function TransportCapacityComponentCreator()
      {
         super();
      }
      
      override public function createComponent(param1:WodElementVO) : AComponent
      {
         var _loc2_:TransportCapacityComponent = new TransportCapacityComponent();
         _loc2_.capacity = parseInt(param1.xmlElement.attribute("transportCapacity"));
         return _loc2_;
      }
   }
}

