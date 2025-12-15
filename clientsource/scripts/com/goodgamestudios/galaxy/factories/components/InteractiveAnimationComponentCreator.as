package com.goodgamestudios.galaxy.factories.components
{
   import com.goodgamestudios.component.AComponent;
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.model.components.basic.WodElementVO;
   import com.goodgamestudios.galaxy.world.vo.component.InteractiveAnimationComponent;
   
   public class InteractiveAnimationComponentCreator extends AComponentCreator
   {
      
      public function InteractiveAnimationComponentCreator()
      {
         super();
      }
      
      override public function createComponent(param1:WodElementVO) : AComponent
      {
         var _loc2_:InteractiveAnimationComponent = new InteractiveAnimationComponent();
         _loc2_.scriptAnimationDelayInMS = parseInt(param1.xmlElement.attribute("animationDelay"));
         _loc2_.isInteractive = parseInt(param1.xmlElement.attribute("interactive")) == 1;
         _loc2_.frameworkOffset = parseInt(param1.xmlElement.attribute("frameworkOffset"));
         _loc2_.frameRate = Constants_Basic.FRAME_RATE;
         return _loc2_;
      }
   }
}

