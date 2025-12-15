package com.goodgamestudios.galaxy.factories.components
{
   import com.goodgamestudios.component.AComponent;
   import com.goodgamestudios.galaxy.model.components.basic.WodElementVO;
   import com.goodgamestudios.galaxy.world.vo.component.BaseDefinitionComponent;
   
   public class BaseDefinitionComponentCreator extends AComponentCreator
   {
      
      public function BaseDefinitionComponentCreator()
      {
         super();
      }
      
      override public function createComponent(param1:WodElementVO) : AComponent
      {
         var _loc2_:BaseDefinitionComponent = new BaseDefinitionComponent();
         _loc2_.baseID = parseInt(param1.xmlElement.attribute("baseID"));
         _loc2_.forBaseID = parseInt(param1.xmlElement.attribute("forBaseID"));
         return _loc2_;
      }
   }
}

