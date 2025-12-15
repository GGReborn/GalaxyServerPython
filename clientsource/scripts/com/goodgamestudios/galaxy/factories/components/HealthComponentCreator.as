package com.goodgamestudios.galaxy.factories.components
{
   import com.goodgamestudios.component.AComponent;
   import com.goodgamestudios.galaxy.model.components.basic.WodElementVO;
   import com.goodgamestudios.galaxy.world.vo.component.HealthComponent;
   
   public class HealthComponentCreator extends AComponentCreator
   {
      
      public function HealthComponentCreator()
      {
         super();
      }
      
      override public function createComponent(param1:WodElementVO) : AComponent
      {
         var _loc2_:HealthComponent = new HealthComponent();
         _loc2_.maxHitpoints = parseInt(param1.xmlElement.attribute("hitpoints"));
         return _loc2_;
      }
   }
}

