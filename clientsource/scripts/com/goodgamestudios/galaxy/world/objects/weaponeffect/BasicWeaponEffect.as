package com.goodgamestudios.galaxy.world.objects.weaponeffect
{
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.world.battleSystem.GalaxyBattleWeaponEffectManager;
   import com.goodgamestudios.galaxy.world.objects.unit.unit.BasicUnit;
   import com.goodgamestudios.galaxy.world.vo.component.MovementComponent;
   import com.goodgamestudios.galaxy.world.vo.weaponeffect.BasicWeaponEffectVO;
   import com.goodgamestudios.isocore.VisualElement;
   import com.gskinner.motion.GTween;
   import com.gskinner.motion.GTweener;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.utils.getTimer;
   
   public class BasicWeaponEffect extends VisualElement
   {
      
      public function BasicWeaponEffect()
      {
         super();
      }
      
      override protected function initVisualRep() : void
      {
         disp = new Sprite();
         disp.mouseChildren = true;
         this.createDisp();
         disp.cacheAsBitmap = false;
         isMutable = true;
      }
      
      protected function createDisp() : void
      {
         var _loc1_:MovieClip = null;
         _loc1_ = GalaxyBattleWeaponEffectManager.instance().getAsset(this.weaponEffectVO.assetClassName);
         disp.rotationZ = this.weaponEffectVO.angle - 90;
         disp.addChild(_loc1_);
         _loc1_.play();
         this.startTweenWeaponEffect();
      }
      
      private function startTweenWeaponEffect() : void
      {
         var _loc1_:Function = null;
         if(this.weaponEffectVO.reflected)
         {
            this.weaponEffectVO.time * 0.5;
            _loc1_ = this.startReflectionTween;
         }
         else
         {
            _loc1_ = this.onTweenComplete;
         }
         this.disp.x = this.initialX;
         this.disp.y = this.initialY;
         GTweener.to(this.disp,this.weaponEffectVO.time,{
            "x":this.movementComponent.targetPosition.x + Constants_Basic.ISOTILESIZE_Y,
            "y":this.movementComponent.targetPosition.y - BasicUnit.UNIT_Y_POS_OFFSET
         },{"onComplete":_loc1_});
      }
      
      private function startReflectionTween(param1:GTween) : void
      {
         this.disp.rotationZ += 180;
         GTweener.to(this.disp,this.weaponEffectVO.time,{
            "x":this.initialX,
            "y":this.initialY
         },{"onComplete":this.onTweenComplete});
      }
      
      protected function onTweenComplete(param1:GTween) : void
      {
         die(getTimer());
      }
      
      override public function get initialX() : Number
      {
         return this.movementComponent.x;
      }
      
      override public function get initialY() : Number
      {
         return this.movementComponent.y;
      }
      
      protected function get movementComponent() : MovementComponent
      {
         return this.weaponEffectVO.getComponent(MovementComponent.TYPE) as MovementComponent;
      }
      
      protected function get weaponEffectVO() : BasicWeaponEffectVO
      {
         return vo as BasicWeaponEffectVO;
      }
      
      override public function remove() : void
      {
         GTweener.removeTweens(disp);
         super.remove();
      }
   }
}

