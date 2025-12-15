package com.goodgamestudios.galaxy.model.components.station
{
   import com.goodgamestudios.galaxy.constants.Constants_Time;
   import com.goodgamestudios.galaxy.view.helper.GalaxyTimeStringHelper;
   import com.goodgamestudios.signal.NoneValueSignal;
   import com.goodgamestudios.signal.StringSignal;
   import com.goodgamestudios.stringhelper.TimeStringHelper;
   import flash.utils.getTimer;
   
   public class GalaxyStationShield
   {
      
      private var _remainingTimeInSeconds:Number;
      
      public var shieldTimeChangeSignal:StringSignal = new StringSignal();
      
      public var shieldChangeSignal:NoneValueSignal = new NoneValueSignal();
      
      public function GalaxyStationShield()
      {
         super();
      }
      
      public function update(param1:Number) : void
      {
         if(!this.isShielded)
         {
            return;
         }
         this.shieldTimeChangeSignal.signal(this.remainingTime);
      }
      
      public function get timeLeft() : Number
      {
         return Math.ceil((this._remainingTimeInSeconds - getTimer()) * Constants_Time.MILLISEC2SEC);
      }
      
      public function get isShielded() : Boolean
      {
         return this.timeLeft > 0;
      }
      
      public function get remainingTime() : String
      {
         return TimeStringHelper.getShortTimeStringBySeconds(this.timeLeft,TimeStringHelper.HOURS_MINUTES_SECONDS_FORMAT);
      }
      
      public function get remainingTimeDMH() : String
      {
         return GalaxyTimeStringHelper.getToolTipTime(this.timeLeft);
      }
      
      public function parseData(param1:Object) : void
      {
         this._remainingTimeInSeconds = param1.SPS * Constants_Time.SEC2MILLISEC + getTimer();
         this.shieldChangeSignal.signal();
      }
      
      public function destroyShield() : void
      {
         this._remainingTimeInSeconds = 0;
      }
   }
}

