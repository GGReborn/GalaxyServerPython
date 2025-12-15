package com.goodgamestudios.galaxy.world.battleSystem
{
   import com.goodgamestudios.galaxy.factories.GalaxyWorldObjectCreator;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.damageeffect.UnitExplosionDamageEffect;
   import flash.display.MovieClip;
   import flash.utils.getDefinitionByName;
   
   public class GalaxyBattleExplosionEffectManager
   {
      
      protected static var effectManager:GalaxyBattleExplosionEffectManager;
      
      public function GalaxyBattleExplosionEffectManager()
      {
         super();
      }
      
      public static function instance() : GalaxyBattleExplosionEffectManager
      {
         if(!effectManager)
         {
            effectManager = new GalaxyBattleExplosionEffectManager();
         }
         return effectManager as GalaxyBattleExplosionEffectManager;
      }
      
      public function createEffectVO(param1:String) : GalaxyWorldObjectVO
      {
         var _loc2_:UnitExplosionDamageEffect = null;
         _loc2_ = new UnitExplosionDamageEffect();
         _loc2_.type = "Explosion";
         _loc2_.group = GalaxyWorldObjectCreator.GROUP_DAMAGEEFFECT;
         _loc2_.name = param1;
         return _loc2_;
      }
      
      public function createEffectAsset(param1:String, param2:String) : MovieClip
      {
         var _loc3_:String = param2 + "_" + param1;
         var _loc4_:Class = getDefinitionByName(_loc3_) as Class;
         var _loc5_:MovieClip = new _loc4_();
         _loc5_.gotoAndPlay(1);
         return _loc5_;
      }
   }
}

