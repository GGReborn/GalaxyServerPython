package com.goodgamestudios.galaxy.factories.components
{
   import com.goodgamestudios.component.AComponent;
   import com.goodgamestudios.galaxy.model.components.basic.WodElementVO;
   
   public interface IComponentCreator
   {
      
      function createComponent(param1:WodElementVO) : AComponent;
      
      function decorateComponent(param1:AComponent, param2:Class) : AComponent;
      
      function undecorateComponent(param1:AComponent) : AComponent;
   }
}

