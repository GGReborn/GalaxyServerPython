package com.goodgamestudios.galaxy.factories.components
{
   import com.goodgamestudios.component.AComponent;
   import com.goodgamestudios.galaxy.model.components.basic.WodElementVO;
   import com.goodgamestudios.galaxy.world.vo.component.ModulesComponent;
   
   public class ModuleComponentCreator extends AComponentCreator
   {
      
      public function ModuleComponentCreator()
      {
         super();
      }
      
      override public function createComponent(param1:WodElementVO) : AComponent
      {
         var _loc2_:ModulesComponent = new ModulesComponent();
         _loc2_.maxModules = parseInt(param1.xmlElement.attribute("modules"));
         return _loc2_;
      }
   }
}

