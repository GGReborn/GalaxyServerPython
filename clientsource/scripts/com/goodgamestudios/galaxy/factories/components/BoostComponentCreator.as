package com.goodgamestudios.galaxy.factories.components
{
   import com.goodgamestudios.component.AComponent;
   import com.goodgamestudios.galaxy.factories.GalaxyWorldObjectCreator;
   import com.goodgamestudios.galaxy.model.components.basic.WodElementVO;
   import com.goodgamestudios.galaxy.world.vo.component.boostcomponent.BoostComponent;
   import com.goodgamestudios.galaxy.world.vo.component.boostcomponent.DecorationBuildingBoostComponent;
   
   public class BoostComponentCreator extends AComponentCreator
   {
      
      public function BoostComponentCreator()
      {
         super();
      }
      
      override public function createComponent(param1:WodElementVO) : AComponent
      {
         var _loc2_:BoostComponent = new BoostComponent();
         if(param1.type == GalaxyWorldObjectCreator.TYPE_DECORATION)
         {
            _loc2_ = decorateComponent(_loc2_,DecorationBuildingBoostComponent) as BoostComponent;
         }
         _loc2_.boostValue = param1.xmlElement.attribute("boost");
         _loc2_.boostType = String(param1.xmlElement.attribute("name"));
         _loc2_.boostRange = parseInt(param1.xmlElement.attribute("boostRange"));
         return _loc2_;
      }
   }
}

