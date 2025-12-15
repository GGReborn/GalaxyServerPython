package com.goodgamestudios.galaxy.world.battleSystem
{
   import com.goodgamestudios.basic.controller.BasicController;
   import com.goodgamestudios.galaxy.constants.Constants_Weapon_Type;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.battle.vo.BattleActionFireVO;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.MovementComponent;
   import com.goodgamestudios.galaxy.world.vo.weaponeffect.BasicWeaponEffectVO;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   
   public class GalaxyBattleWeaponEffectManager
   {
      
      protected static var effectManager:GalaxyBattleWeaponEffectManager;
      
      protected static var _effectClasses:Dictionary;
      
      public function GalaxyBattleWeaponEffectManager()
      {
         super();
      }
      
      public static function instance() : GalaxyBattleWeaponEffectManager
      {
         if(!effectManager)
         {
            effectManager = new GalaxyBattleWeaponEffectManager();
         }
         return effectManager as GalaxyBattleWeaponEffectManager;
      }
      
      public function getAsset(param1:String) : MovieClip
      {
         if(!_effectClasses)
         {
            _effectClasses = new Dictionary();
         }
         if(!_effectClasses[param1])
         {
            this.createEffectBitmaps(param1);
         }
         var _loc2_:MovieClip = new _effectClasses[param1]();
         if(_loc2_)
         {
            _loc2_.scaleX = _loc2_.scaleY = 0.4;
         }
         return _loc2_;
      }
      
      private function createEffectBitmaps(param1:String) : void
      {
         var dispClass:Class = null;
         var visClassName:String = param1;
         try
         {
            dispClass = getDefinitionByName(visClassName) as Class;
            _effectClasses[visClassName] = dispClass;
         }
         catch(e:ReferenceError)
         {
         }
      }
      
      public function createEffectVO(param1:BattleActionFireVO) : GalaxyWorldObjectVO
      {
         var _loc2_:BasicWeaponEffectVO = null;
         _loc2_ = new BasicWeaponEffectVO();
         _loc2_.type = "";
         _loc2_.group = "WeaponEffect";
         _loc2_.height = 1;
         _loc2_.width = 1;
         var _loc3_:Number = param1.targetPosition.x - param1.attackerPosition.x;
         var _loc4_:Number = param1.targetPosition.y - param1.attackerPosition.y;
         var _loc5_:Number = Math.atan2(_loc4_ * -1,_loc3_ * -1);
         var _loc6_:Number = _loc5_ * 180 / Math.PI;
         _loc2_.angle = _loc6_;
         var _loc7_:MovementComponent = new MovementComponent();
         _loc7_.x = param1.attackerPosition.x;
         _loc7_.y = param1.attackerPosition.y;
         _loc7_.targetPosition = param1.targetPosition;
         _loc2_.addComponent(_loc7_);
         _loc2_.reflected = param1.reflected;
         _loc2_.distance = Point.distance(new Point(_loc7_.x,_loc7_.y),_loc7_.targetPosition);
         _loc2_.time = 1 / param1.ammo.moveSpeed * _loc2_.distance;
         _loc2_.assetClassName = param1.ammo.ammoFireAssetClassName;
         switch(param1.ammo.ammoName)
         {
            case Constants_Weapon_Type.RAILGUN:
            case Constants_Weapon_Type.EMP:
            case Constants_Weapon_Type.ION:
            case Constants_Weapon_Type.LASER:
            case Constants_Weapon_Type.PLASMA:
            case Constants_Weapon_Type.ROCKET:
               _loc2_.name = param1.ammo.ammoName;
               this.playBattleSound("SoundEffect_" + _loc2_.name);
               break;
            case Constants_Weapon_Type.SHIPWEAPON_CORVETTE:
            case Constants_Weapon_Type.SHIPWEAPON_CRUISER:
            case Constants_Weapon_Type.SHIPWEAPON_DESTROYER:
            case Constants_Weapon_Type.SHIPWEAPON_DREADNOUGHT:
            case Constants_Weapon_Type.SHIPWEAPON_FRIGATE:
            case Constants_Weapon_Type.SHIPWEAPON_HARVESTER:
               _loc2_.name = Constants_Weapon_Type.LASER;
               this.playBattleSound("SoundEffect_Unit");
               break;
            default:
               _loc2_.name = Constants_Weapon_Type.LASER;
               this.playBattleSound("SoundEffect_" + Constants_Weapon_Type.LASER);
         }
         return _loc2_;
      }
      
      private function playBattleSound(param1:String) : void
      {
         BasicController.getInstance().soundController.setEffectsVolume(0.2 / GalaxyModel.battleData.actionsPerFrame);
         BasicController.getInstance().soundController.playSoundEffectByName(param1);
         BasicController.getInstance().soundController.setEffectsVolume(0.2);
      }
   }
}

