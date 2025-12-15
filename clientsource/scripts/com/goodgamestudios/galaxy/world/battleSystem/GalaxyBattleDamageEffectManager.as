package com.goodgamestudios.galaxy.world.battleSystem
{
   import com.goodgamestudios.galaxy.constants.shared.SplashDamageType;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.damageeffect.BasicDamageEffectVO;
   
   public class GalaxyBattleDamageEffectManager extends GalaxyBattleEffectManager
   {
      
      protected static var effectManager:GalaxyBattleEffectManager;
      
      public function GalaxyBattleDamageEffectManager()
      {
         super();
      }
      
      public static function instance() : GalaxyBattleDamageEffectManager
      {
         if(!effectManager)
         {
            effectManager = new GalaxyBattleDamageEffectManager();
         }
         return effectManager as GalaxyBattleDamageEffectManager;
      }
      
      override public function createEffectVO(param1:String) : GalaxyWorldObjectVO
      {
         var _loc2_:BasicDamageEffectVO = null;
         _loc2_ = new BasicDamageEffectVO();
         _loc2_.type = "";
         _loc2_.group = "DamageEffect";
         switch(int(param1))
         {
            case SplashDamageType.UNDEFINED:
         }
         _loc2_.name = "Basic";
         return _loc2_;
      }
   }
}

