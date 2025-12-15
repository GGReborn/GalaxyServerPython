package com.goodgamestudios.galaxy.factories.components
{
   import com.goodgamestudios.component.AComponent;
   import com.goodgamestudios.galaxy.model.components.basic.WodElementVO;
   import com.goodgamestudios.galaxy.world.vo.component.WeaponComponent;
   
   public class WeaponComponentCreator extends AComponentCreator
   {
      
      public function WeaponComponentCreator()
      {
         super();
      }
      
      override public function createComponent(param1:WodElementVO) : AComponent
      {
         var _loc2_:WeaponComponent = new WeaponComponent();
         var _loc3_:String = param1.xmlElement.attribute("ammunitions");
         _loc2_.ammos = _loc3_.split("!");
         if(_loc2_.ammos.length > 1)
         {
            _loc2_.ammos.pop();
         }
         _loc2_.firerate = parseInt(param1.xmlElement.attribute("attackSpeed"));
         _loc2_.moduleDamage = parseInt(param1.xmlElement.attribute("moduleDamage"));
         return _loc2_;
      }
   }
}

