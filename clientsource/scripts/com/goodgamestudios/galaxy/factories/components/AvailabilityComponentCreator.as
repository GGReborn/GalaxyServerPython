package com.goodgamestudios.galaxy.factories.components
{
   import com.goodgamestudios.component.AComponent;
   import com.goodgamestudios.galaxy.model.components.basic.WodElementVO;
   import com.goodgamestudios.galaxy.world.vo.component.AvailabilityComponent;
   
   public class AvailabilityComponentCreator extends AComponentCreator
   {
      
      public function AvailabilityComponentCreator()
      {
         super();
      }
      
      override public function createComponent(param1:WodElementVO) : AComponent
      {
         var _loc2_:AvailabilityComponent = new AvailabilityComponent();
         _loc2_.event = parseInt(param1.xmlElement.attribute("eventID"));
         return _loc2_;
      }
   }
}

