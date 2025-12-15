package com.goodgamestudios.galaxy.model.components.spaceport
{
   import com.goodgamestudios.galaxy.constants.Constants_Time;
   import com.goodgamestudios.stringhelper.TimeStringHelper;
   import flash.utils.getTimer;
   
   public class GalaxySpacePortDelegate
   {
      
      public var stationId:int;
      
      private var _remainingCooldownInSeconds:int;
      
      private var _capacity:Number;
      
      private var _cooldownFinished:Boolean;
      
      public function GalaxySpacePortDelegate()
      {
         super();
      }
      
      public function set cooldownFinished(param1:Boolean) : void
      {
         this._cooldownFinished = param1;
      }
      
      public function get cooldownFinished() : Boolean
      {
         return this._cooldownFinished;
      }
      
      public function get capacity() : Number
      {
         return this._capacity;
      }
      
      public function set capacity(param1:Number) : void
      {
         this._capacity = param1;
      }
      
      public function set remainingCooldownInSeconds(param1:int) : void
      {
         this._remainingCooldownInSeconds = param1 * Constants_Time.SEC2MILLISEC + getTimer();
      }
      
      public function get timeLeft() : Number
      {
         return Math.ceil((this._remainingCooldownInSeconds - getTimer()) * Constants_Time.MILLISEC2SEC);
      }
      
      public function get formattedCooldown() : String
      {
         return TimeStringHelper.getShortTimeStringBySeconds(this.timeLeft,TimeStringHelper.HOURS_MINUTES_SECONDS_FORMAT);
      }
      
      public function get isCoolingDown() : Boolean
      {
         if(this.timeLeft > 0)
         {
            this._cooldownFinished = false;
         }
         return this.timeLeft > 0;
      }
   }
}

