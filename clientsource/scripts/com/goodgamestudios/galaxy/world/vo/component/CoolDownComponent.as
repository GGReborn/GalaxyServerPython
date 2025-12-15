package com.goodgamestudios.galaxy.world.vo.component
{
   import com.goodgamestudios.component.AComponent;
   import com.goodgamestudios.galaxy.constants.Constants_Time;
   import com.goodgamestudios.signal.ComponentSignal;
   import flash.utils.getTimer;
   
   public class CoolDownComponent extends AComponent
   {
      
      public static const TYPE:String = "COOLDOWN";
      
      private var _coolDownDuration:Number;
      
      private var _coolDownEndTime:Number;
      
      private var _isRunning:Boolean;
      
      public var dependingWeapon:int;
      
      public var coolDownChangeSignal:ComponentSignal = new ComponentSignal();
      
      public function CoolDownComponent()
      {
         super();
         type = TYPE;
      }
      
      public function get isRunning() : Boolean
      {
         return this._isRunning;
      }
      
      public function get coolDownDuration() : Number
      {
         return this._coolDownDuration;
      }
      
      public function set coolDownDuration(param1:Number) : void
      {
         this._coolDownDuration = param1 * Constants_Time.SEC2MILLISEC;
      }
      
      public function get coolDownEndTime() : Number
      {
         return this._coolDownEndTime;
      }
      
      public function set coolDownEndTime(param1:Number) : void
      {
         this._coolDownEndTime = param1;
      }
      
      public function start() : void
      {
         this._coolDownEndTime = this._coolDownDuration + getTimer();
         this._isRunning = true;
      }
      
      public function stop() : void
      {
         this._isRunning = false;
      }
      
      public function get progressInPercent() : Number
      {
         var _loc1_:Number = 1 - this.timeRemaining / (this._coolDownDuration * Constants_Time.MILLISEC2SEC);
         return Math.min(Math.max(_loc1_,0),1);
      }
      
      public function get progressTimeLeftInSeconds() : Number
      {
         return this.timeRemaining;
      }
      
      private function get timeRemaining() : Number
      {
         return Math.ceil(this._coolDownEndTime - (this._coolDownDuration + getTimer())) * Constants_Time.MILLISEC2SEC;
      }
      
      override public function update(param1:int) : void
      {
         if(!this._isRunning)
         {
            return;
         }
         if(this._coolDownDuration + param1 >= this._coolDownEndTime)
         {
            this.stop();
         }
         this.coolDownChangeSignal.signal(this);
      }
   }
}

