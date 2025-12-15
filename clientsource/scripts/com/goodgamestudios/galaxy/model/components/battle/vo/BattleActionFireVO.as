package com.goodgamestudios.galaxy.model.components.battle.vo
{
   import com.goodgamestudios.galaxy.world.vo.component.AmmoComponent;
   import flash.geom.Point;
   
   public class BattleActionFireVO
   {
      
      public var attackerID:int;
      
      public var targetID:int;
      
      public var reflected:Boolean;
      
      public var ammoBaseId:int;
      
      public var attackerPosition:Point;
      
      public var targetPosition:Point;
      
      public var ammo:AmmoComponent;
      
      public var weaponEffectDelay:Number;
      
      public var effectedTargetBattleActionHpVO:BattleActionHpVO;
      
      public function BattleActionFireVO()
      {
         super();
      }
   }
}

