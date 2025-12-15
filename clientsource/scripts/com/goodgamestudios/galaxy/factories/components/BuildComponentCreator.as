package com.goodgamestudios.galaxy.factories.components
{
   import com.goodgamestudios.component.AComponent;
   import com.goodgamestudios.galaxy.model.components.basic.WodElementVO;
   import com.goodgamestudios.galaxy.world.vo.component.BuildComponent;
   
   public class BuildComponentCreator extends AComponentCreator
   {
      
      public function BuildComponentCreator()
      {
         super();
      }
      
      override public function createComponent(param1:WodElementVO) : AComponent
      {
         var _loc2_:BuildComponent = new BuildComponent();
         _loc2_.buildDuration = parseInt(param1.xmlElement.attribute("buildTime"));
         _loc2_.buildDurationTutorial = parseInt(param1.xmlElement.attribute("buildTimeTutorial"));
         _loc2_.indestructable = parseInt(param1.xmlElement.attribute("indestructable")) == 1;
         return _loc2_;
      }
   }
}

