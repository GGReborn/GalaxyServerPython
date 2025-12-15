package com.goodgamestudios.galaxy.factories.components
{
   import com.goodgamestudios.component.AComponent;
   import com.goodgamestudios.galaxy.model.components.basic.WodElementVO;
   import com.goodgamestudios.galaxy.world.vo.component.PortalComponent;
   
   public class PortalComponentCreator extends AComponentCreator
   {
      
      public function PortalComponentCreator()
      {
         super();
      }
      
      override public function createComponent(param1:WodElementVO) : AComponent
      {
         var _loc2_:PortalComponent = new PortalComponent();
         _loc2_.travelCosts = parseInt(param1.xmlElement.attribute("travelCosts"));
         return _loc2_;
      }
   }
}

