package com.goodgamestudios.galaxy.model.components.buildlist
{
   import com.goodgamestudios.galaxy.constants.Constants_Time;
   import flash.utils.getTimer;
   
   public class BasicSlotVO
   {
      
      public static const SLOTSTATE_FREE:int = -1;
      
      public static const SLOTSTATE_LOCKED:int = -2;
      
      public static const SLOTSTATE_PAUSED:int = -3;
      
      protected var _timeTillLocked:int;
      
      protected var _lockTimestamp:Number;
      
      private var _pos:int;
      
      public function BasicSlotVO()
      {
         super();
      }
      
      public function fillFromParamObj(param1:Object) : void
      {
      }
      
      protected function setLockTimestamp() : void
      {
         if(this._timeTillLocked > 0)
         {
            this._lockTimestamp = getTimer() + (this._timeTillLocked + 1) * Constants_Time.SEC2MILLISEC;
         }
         else
         {
            this._lockTimestamp = Number.MAX_VALUE;
         }
      }
      
      public function get remainingTimeInSeconds() : int
      {
         return (this._lockTimestamp - getTimer()) * Constants_Time.MILLISEC2SEC;
      }
      
      public function get isAlwaysUnlocked() : Boolean
      {
         return this._timeTillLocked == -1;
      }
      
      public function get lockTimestamp() : Number
      {
         return this._lockTimestamp;
      }
      
      public function get timeTillLocked() : int
      {
         return this._timeTillLocked;
      }
      
      public function get isFirst() : Boolean
      {
         return this.pos == 0;
      }
      
      public function get pos() : int
      {
         return this._pos;
      }
      
      public function set pos(param1:int) : void
      {
         this._pos = param1;
      }
      
      public function get isFree() : Boolean
      {
         return false;
      }
      
      public function get isLocked() : Boolean
      {
         return false;
      }
   }
}

