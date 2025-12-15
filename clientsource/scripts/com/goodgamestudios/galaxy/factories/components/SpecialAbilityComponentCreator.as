package com.goodgamestudios.galaxy.factories.components
{
   import com.goodgamestudios.component.AComponent;
   import com.goodgamestudios.galaxy.model.components.basic.WodElementVO;
   import com.goodgamestudios.galaxy.world.vo.component.SpecialAbilityComponent;
   
   public class SpecialAbilityComponentCreator extends AComponentCreator
   {
      
      public function SpecialAbilityComponentCreator()
      {
         super();
      }
      
      override public function createComponent(param1:WodElementVO) : AComponent
      {
         var _loc3_:SpecialAbilityComponent = null;
         var _loc2_:String = String(param1.xmlElement.attribute("special"));
         if(Boolean(_loc2_) && _loc2_ != "")
         {
            _loc3_ = new SpecialAbilityComponent();
            _loc3_.ability = _loc2_;
            return _loc3_;
         }
         return null;
      }
   }
}

