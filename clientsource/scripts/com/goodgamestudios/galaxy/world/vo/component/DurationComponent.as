package com.goodgamestudios.galaxy.world.vo.component
{
   import com.goodgamestudios.basic.model.BasicModel;
   import com.goodgamestudios.component.AComponent;
   import com.goodgamestudios.galaxy.constants.Constants_Time;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.helper.GalaxyTimeStringHelper;
   import com.goodgamestudios.signal.StringSignal;
   import com.goodgamestudios.stringhelper.TimeStringHelper;
   import flash.utils.getTimer;
   
   public class DurationComponent extends AComponent
   {
      
      public static const TYPE:String = "DURATION";
      
      private var _remainingDuration:Number;
      
      private var _duration:Number;
      
      public var durationComponentTimerChangedSignal:StringSignal = new StringSignal();
      
      public function DurationComponent()
      {
         super();
         type = TYPE;
      }
      
      public function get duration() : Number
      {
         return this._duration;
      }
      
      public function set duration(param1:Number) : void
      {
         this._duration = param1;
      }
      
      public function get durationInDays() : Number
      {
         return Math.floor(this._duration * Constants_Time.SEC2HOURES / 24);
      }
      
      public function get durationInHours() : Number
      {
         return Math.floor(this._duration * Constants_Time.SEC2HOURES);
      }
      
      public function get durationString() : String
      {
         return TimeStringHelper.getTimeToString(this.duration,TimeStringHelper.TWO_TIME_FORMAT,GalaxyModel.languageData.getTextById);
      }
      
      public function get remainingDuration() : Number
      {
         return this._remainingDuration;
      }
      
      public function set remainingDuration(param1:Number) : void
      {
         this._remainingDuration = param1;
      }
      
      public function get remainingDurationInSeconds() : Number
      {
         return (this._remainingDuration - getTimer()) * Constants_Time.MILLISEC2SEC;
      }
      
      public function get remainingDurationString() : String
      {
         return TimeStringHelper.getTimeToString(this.remainingDurationInSeconds,TimeStringHelper.TWO_TIME_FORMAT,BasicModel.languageData.getTextById);
      }
      
      public function get remainingDurationTimeString() : String
      {
         return TimeStringHelper.getShortTimeString(this.remainingDurationInSeconds * Constants_Time.SEC2MILLISEC,TimeStringHelper.HOURS_MINUTES_SECONDS_FORMAT);
      }
      
      public function get remainingDurationStringToolTipTime() : String
      {
         return GalaxyTimeStringHelper.getToolTipTime(this.remainingDurationInSeconds);
      }
      
      override public function update(param1:int) : void
      {
         this.durationComponentTimerChangedSignal.signal(this.remainingDurationTimeString);
      }
   }
}

