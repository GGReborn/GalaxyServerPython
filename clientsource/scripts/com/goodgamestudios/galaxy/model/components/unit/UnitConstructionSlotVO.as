package com.goodgamestudios.galaxy.model.components.unit
{
   import com.goodgamestudios.galaxy.constants.Constants_Time;
   import com.goodgamestudios.galaxy.model.components.buildlist.BasicSlotVO;
   import com.goodgamestudios.galaxy.model.components.buildlist.ISlotVO;
   import com.goodgamestudios.signal.NoneValueSignal;
   import flash.utils.getTimer;
   
   public class UnitConstructionSlotVO extends BasicSlotVO implements ISlotVO
   {
      
      private var _wodId:int;
      
      private var _state:int;
      
      private var _amount:int;
      
      private var _buildDuration:Number;
      
      private var _objectProgressInMS:Number;
      
      private var _objectRestInMS:Number;
      
      public var unitPackageSlotUpdateSignal:NoneValueSignal = new NoneValueSignal();
      
      public function UnitConstructionSlotVO()
      {
         super();
      }
      
      override public function fillFromParamObj(param1:Object) : void
      {
         this._wodId = param1.WID;
         this._state = param1.S;
         this._amount = param1.A;
         this._objectProgressInMS = param1.PIS * Constants_Time.SEC2MILLISEC + getTimer();
         this._objectRestInMS = param1.RIS * Constants_Time.SEC2MILLISEC + getTimer();
         this._buildDuration = (param1.PIS + param1.RIS) * Constants_Time.SEC2MILLISEC;
      }
      
      public function get progressInPercent() : Number
      {
         var _loc1_:Number = this._objectRestInMS - getTimer();
         return 1 - _loc1_ / this._buildDuration;
      }
      
      public function get progressTimeLeftInSeconds() : Number
      {
         return Math.ceil((this._objectRestInMS - getTimer()) * Constants_Time.MILLISEC2SEC);
      }
      
      public function update() : void
      {
         this.unitPackageSlotUpdateSignal.signal();
      }
      
      override public function get isFree() : Boolean
      {
         return this._state == SLOTSTATE_FREE;
      }
      
      override public function get isLocked() : Boolean
      {
         return this._state == SLOTSTATE_LOCKED;
      }
      
      public function get isPaused() : Boolean
      {
         return this._state == SLOTSTATE_PAUSED;
      }
      
      public function get isInProgress() : Boolean
      {
         return this._wodId > 0 && !this.isFree && !this.isLocked && !this.isPaused;
      }
      
      public function get wodId() : int
      {
         return this._wodId;
      }
      
      public function set wodId(param1:int) : void
      {
         this._wodId = param1;
      }
      
      public function get amount() : int
      {
         return this._amount;
      }
      
      public function set amount(param1:int) : void
      {
         this._amount = param1;
      }
   }
}

