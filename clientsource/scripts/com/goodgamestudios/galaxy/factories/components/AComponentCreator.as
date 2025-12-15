package com.goodgamestudios.galaxy.factories.components
{
   import com.goodgamestudios.component.AComponent;
   import com.goodgamestudios.galaxy.model.components.basic.WodElementVO;
   
   public class AComponentCreator implements IComponentCreator
   {
      
      public function AComponentCreator()
      {
         super();
      }
      
      public function createComponent(param1:WodElementVO) : AComponent
      {
         return null;
      }
      
      public function decorateComponent(param1:AComponent, param2:Class) : AComponent
      {
         return new param2(param1) as AComponent;
      }
      
      public function undecorateComponent(param1:AComponent) : AComponent
      {
         return null;
      }
   }
}

