package com.goodgamestudios.galaxy.factories.components
{
   import com.goodgamestudios.component.AComponent;
   import com.goodgamestudios.galaxy.model.components.basic.WodElementVO;
   import com.goodgamestudios.galaxy.world.vo.component.CoolDownComponent;
   
   public class CoolDownComponentCreator extends AComponentCreator
   {
      
      public function CoolDownComponentCreator()
      {
         super();
      }
      
      override public function createComponent(param1:WodElementVO) : AComponent
      {
         var _loc2_:CoolDownComponent = new CoolDownComponent();
         _loc2_.coolDownDuration = parseInt(param1.xmlElement.attribute("cooldown"));
         return _loc2_;
      }
   }
}

