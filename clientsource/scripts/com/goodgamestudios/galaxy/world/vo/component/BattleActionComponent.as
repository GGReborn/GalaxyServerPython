package com.goodgamestudios.galaxy.world.vo.component
{
   import com.goodgamestudios.component.AComponent;
   import com.goodgamestudios.galaxy.constants.Constants_Time;
   import com.goodgamestudios.galaxy.world.vo.component.manager.GalaxyComponentMessageManager;
   import flash.utils.getTimer;
   
   public class BattleActionComponent extends AComponent
   {
      
      public static const TYPE:String = "BATTLEACTION";
      
      private var _weaponEffectDelay:Number;
      
      private var _changedHP:Number;
      
      private var _ammoHitAssetClassName:String;
      
      private var _hitAni:Boolean;
      
      public function BattleActionComponent()
      {
         super();
         type = TYPE;
         this._weaponEffectDelay = 0;
      }
      
      override public function update(param1:int) : void
      {
         if(this.weaponEffectDelay > 0 && param1 >= this.weaponEffectDelay)
         {
            this.weaponEffectDelay = 0;
            this.notify();
         }
      }
      
      private function notify() : void
      {
         getParent().messageManager.notifyFunctions(GalaxyComponentMessageManager.BATTLE_HP_CHANGE,[this]);
      }
      
      public function get weaponEffectDelay() : Number
      {
         return this._weaponEffectDelay;
      }
      
      public function set weaponEffectDelay(param1:Number) : void
      {
         this._weaponEffectDelay = param1 * Constants_Time.SEC2MILLISEC + getTimer();
      }
      
      public function get changedHP() : Number
      {
         return this._changedHP;
      }
      
      public function set changedHP(param1:Number) : void
      {
         this._changedHP = param1;
      }
      
      public function get ammoHitAssetClassName() : String
      {
         return this._ammoHitAssetClassName;
      }
      
      public function set ammoHitAssetClassName(param1:String) : void
      {
         this._ammoHitAssetClassName = param1;
      }
      
      public function get hitAni() : Boolean
      {
         return this._hitAni;
      }
      
      public function set hitAni(param1:Boolean) : void
      {
         this._hitAni = param1;
      }
   }
}

