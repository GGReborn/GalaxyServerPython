package com.goodgamestudios.galaxy.world.objects.weaponeffect
{
   import com.gskinner.motion.GTween;
   import com.gskinner.motion.GTweener;
   import com.gskinner.motion.easing.Bounce;
   import flash.utils.getTimer;
   
   public class EmpWeaponEffect extends BasicWeaponEffect
   {
      
      public function EmpWeaponEffect()
      {
         super();
      }
      
      override protected function onTweenComplete(param1:GTween) : void
      {
         weaponEffectVO.time = 0.3;
         GTweener.removeTweens(disp);
         GTweener.to(disp,weaponEffectVO.time,{
            "scaleX":2,
            "scaleY":2
         },{
            "ease":Bounce.easeInOut,
            "onComplete":this.onSecondTweenComplete
         });
         super.onTweenComplete(param1);
      }
      
      protected function onSecondTweenComplete(param1:GTween) : void
      {
         die(getTimer());
      }
   }
}

