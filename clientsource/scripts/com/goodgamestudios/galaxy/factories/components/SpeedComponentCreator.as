package com.goodgamestudios.galaxy.factories.components
{
   import com.goodgamestudios.component.AComponent;
   import com.goodgamestudios.galaxy.model.components.basic.WodElementVO;
   import com.goodgamestudios.galaxy.world.vo.component.SpeedComponent;
   
   public class SpeedComponentCreator extends AComponentCreator
   {
      
      public function SpeedComponentCreator()
      {
         super();
      }
      
      override public function createComponent(param1:WodElementVO) : AComponent
      {
         var _loc2_:SpeedComponent = new SpeedComponent();
         _loc2_.speed = parseInt(param1.xmlElement.attribute("speed"));
         return _loc2_;
      }
   }
}

