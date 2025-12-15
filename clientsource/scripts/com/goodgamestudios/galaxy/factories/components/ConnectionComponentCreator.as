package com.goodgamestudios.galaxy.factories.components
{
   import com.goodgamestudios.component.AComponent;
   import com.goodgamestudios.galaxy.model.components.basic.WodElementVO;
   import com.goodgamestudios.galaxy.world.vo.component.ConnectionComponent;
   
   public class ConnectionComponentCreator extends AComponentCreator
   {
      
      public function ConnectionComponentCreator()
      {
         super();
      }
      
      override public function createComponent(param1:WodElementVO) : AComponent
      {
         return new ConnectionComponent();
      }
   }
}

