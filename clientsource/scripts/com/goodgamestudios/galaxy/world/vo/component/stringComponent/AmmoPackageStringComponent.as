package com.goodgamestudios.galaxy.world.vo.component.stringComponent
{
   public class AmmoPackageStringComponent extends StringComponentDecorator
   {
      
      public function AmmoPackageStringComponent(param1:StringComponent)
      {
         super(param1);
      }
      
      public function get className() : String
      {
         return objectType + "_" + objectName + "_" + textId;
      }
   }
}

