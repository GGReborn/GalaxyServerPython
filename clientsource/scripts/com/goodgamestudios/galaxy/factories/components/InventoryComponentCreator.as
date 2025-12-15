package com.goodgamestudios.galaxy.factories.components
{
   import com.goodgamestudios.component.AComponent;
   import com.goodgamestudios.galaxy.model.components.basic.WodElementVO;
   import com.goodgamestudios.galaxy.world.vo.component.InventoryComponent;
   
   public class InventoryComponentCreator extends AComponentCreator
   {
      
      public function InventoryComponentCreator()
      {
         super();
      }
      
      override public function createComponent(param1:WodElementVO) : AComponent
      {
         return new InventoryComponent();
      }
   }
}

