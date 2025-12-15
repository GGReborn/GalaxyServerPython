package com.goodgamestudios.galaxy.world.vo.component
{
   import com.goodgamestudios.component.AComponent;
   import com.goodgamestudios.galaxy.world.vo.component.manager.GalaxyComponentMessageManager;
   import com.goodgamestudios.signal.ComponentSignal;
   
   public class HealthComponent extends AComponent
   {
      
      public static const TYPE:String = "HEALTH";
      
      private var _maxHitpoints:Number;
      
      private var _hitpoints:Number;
      
      private var _updateHitpoints:Number;
      
      public var healthChangeByRepairSignal:ComponentSignal = new ComponentSignal();
      
      public var updateHitpointsSignal:ComponentSignal = new ComponentSignal();
      
      public var battleHPChangeSignal:ComponentSignal = new ComponentSignal();
      
      public function HealthComponent()
      {
         super();
         type = TYPE;
      }
      
      override public function toString() : String
      {
         return "HealthComponent{_maxHitpoints:" + this._maxHitpoints + ", _hitpoints:" + this._hitpoints + ", _updateHitpoints:" + this._updateHitpoints + "}";
      }
      
      override public function subscripeToMessageManager() : void
      {
         getParent().messageManager.subscripeToManager(GalaxyComponentMessageManager.REPAIR_PROGRESS,this.onRepairProgress);
         getParent().messageManager.subscripeToManager(GalaxyComponentMessageManager.BATTLE_HP_CHANGE,this.onBattleHPChange);
      }
      
      override public function unsubscripeFromMessageManager() : void
      {
         getParent().messageManager.unsubscripeFromManager(GalaxyComponentMessageManager.REPAIR_PROGRESS,this.onRepairProgress);
         getParent().messageManager.unsubscripeFromManager(GalaxyComponentMessageManager.BATTLE_HP_CHANGE,this.onBattleHPChange);
      }
      
      public function get isDamaged() : Boolean
      {
         return this.hitpoints < this.maxHitpoints;
      }
      
      public function get damageInPercent() : Number
      {
         return 1 - this.hitpoints / this.maxHitpoints;
      }
      
      public function get isDeadByHitPoints() : Boolean
      {
         return this.hitpoints <= 0;
      }
      
      public function get hitpointsInPercent() : Number
      {
         return this.hitpoints / this.maxHitpoints;
      }
      
      public function get hitpoints() : Number
      {
         return this._hitpoints;
      }
      
      public function getHitpointsAtRepairProgress(param1:int) : Number
      {
         return this._maxHitpoints * param1 / 100;
      }
      
      public function set hitpoints(param1:Number) : void
      {
         this._hitpoints = this._updateHitpoints = param1;
      }
      
      public function get updateHitpoints() : Number
      {
         return this._updateHitpoints;
      }
      
      public function set updateHitpoints(param1:Number) : void
      {
         this.hitpoints = param1;
         this.updateHitpointsSignal.signal(this);
      }
      
      public function get maxHitpoints() : Number
      {
         return this._maxHitpoints;
      }
      
      public function set maxHitpoints(param1:Number) : void
      {
         this._maxHitpoints = param1;
      }
      
      private function onRepairProgress(param1:Array) : void
      {
         this.healthChangeByRepairSignal.signal(this);
      }
      
      private function onBattleHPChange(param1:Array) : void
      {
         var _loc2_:AComponent = param1.shift();
         this.battleHPChangeSignal.signal(_loc2_);
      }
      
      public function battleHPValues(param1:int) : Array
      {
         var _loc2_:String = null;
         var _loc3_:Boolean = false;
         if(this.hitpoints > param1)
         {
            _loc2_ = "-" + (this.hitpoints - param1);
            _loc3_ = true;
         }
         else if(this.hitpoints < param1)
         {
            _loc2_ = "+" + (param1 - this.hitpoints);
            _loc3_ = false;
         }
         else
         {
            _loc2_ = "0";
            _loc3_ = false;
         }
         return [_loc3_,_loc2_];
      }
   }
}

