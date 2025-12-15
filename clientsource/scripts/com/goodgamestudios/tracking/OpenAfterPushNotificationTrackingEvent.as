package com.goodgamestudios.tracking
{
   public class OpenAfterPushNotificationTrackingEvent extends BasicTrackingEvent
   {
      
      public static const EVENT_ID:int = 69;
      
      public var playerId:int = -1;
      
      public var pushNotificationId:int;
      
      public function OpenAfterPushNotificationTrackingEvent(param1:String)
      {
         super(param1);
      }
      
      override public function getVars() : Object
      {
         var _loc1_:Object = new Object();
         _loc1_.playerId = this.playerId;
         _loc1_.var_1 = this.pushNotificationId;
         return _loc1_;
      }
   }
}

