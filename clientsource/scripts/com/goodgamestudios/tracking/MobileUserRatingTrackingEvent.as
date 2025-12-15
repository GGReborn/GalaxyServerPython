package com.goodgamestudios.tracking
{
   public class MobileUserRatingTrackingEvent extends BasicTrackingEvent
   {
      
      public static const TYPE_RATE_NOW:int = 1;
      
      public static const TYPE_NOT_NOW:int = 2;
      
      public static const TYPE_NEVER:int = 3;
      
      public static const EVENT_ID:int = 71;
      
      public var playerId:int = -1;
      
      public var trackType:int;
      
      public function MobileUserRatingTrackingEvent(param1:String)
      {
         super(param1);
      }
      
      override public function getVars() : Object
      {
         var _loc1_:Object = new Object();
         _loc1_.playerId = this.playerId;
         _loc1_.var_1 = this.trackType;
         return _loc1_;
      }
   }
}

