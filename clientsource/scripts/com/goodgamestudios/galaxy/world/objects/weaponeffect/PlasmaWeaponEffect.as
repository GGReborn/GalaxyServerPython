package com.goodgamestudios.galaxy.world.objects.weaponeffect
{
   public class PlasmaWeaponEffect extends BasicWeaponEffect
   {
      
      public static const OFFSET_X:Number = 30;
      
      public function PlasmaWeaponEffect()
      {
         super();
      }
      
      override public function set visualX(param1:Number) : void
      {
         super.visualX = param1 + OFFSET_X;
      }
      
      override public function set visualY(param1:Number) : void
      {
         super.visualY = param1;
      }
   }
}

