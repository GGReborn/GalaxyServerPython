package com.goodgamestudios.galaxy.factories.components
{
   import com.goodgamestudios.component.AComponent;
   import com.goodgamestudios.galaxy.model.components.basic.WodElementVO;
   import com.goodgamestudios.galaxy.world.vo.component.ResearchComponent;
   
   public class ResearchComponentCreator extends AComponentCreator
   {
      
      public function ResearchComponentCreator()
      {
         super();
      }
      
      override public function createComponent(param1:WodElementVO) : AComponent
      {
         var _loc2_:ResearchComponent = new ResearchComponent();
         _loc2_.unlocksWodID = parseInt(param1.xmlElement.attribute("unlocksWodID"));
         _loc2_.unlocksModuleID = parseInt(param1.xmlElement.attribute("unlocksModuleID"));
         return _loc2_;
      }
   }
}

