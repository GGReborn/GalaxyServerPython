package com.goodgamestudios.galaxy.factories.components
{
   import com.goodgamestudios.component.AComponent;
   import com.goodgamestudios.galaxy.model.components.basic.WodElementVO;
   import com.goodgamestudios.galaxy.world.vo.component.HqComponent;
   
   public class HqComponentCreator extends AComponentCreator
   {
      
      public function HqComponentCreator()
      {
         super();
      }
      
      override public function createComponent(param1:WodElementVO) : AComponent
      {
         return new HqComponent();
      }
   }
}

