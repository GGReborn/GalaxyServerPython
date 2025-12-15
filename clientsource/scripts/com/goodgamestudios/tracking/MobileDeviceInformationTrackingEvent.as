package com.goodgamestudios.tracking
{
   public class MobileDeviceInformationTrackingEvent extends BasicTrackingEvent
   {
      
      public static const TYPE_REGISTER:int = 1;
      
      public static const TYPE_LOGIN:int = 2;
      
      public static const TYPE_INSTALL:int = 3;
      
      public static const EVENT_ID:int = 70;
      
      public var playerId:int = -1;
      
      public var accountID:String = "-1";
      
      public var trackType:int;
      
      public var store:int;
      
      public var deviceInfo:String;
      
      public function MobileDeviceInformationTrackingEvent(param1:String)
      {
         super(param1);
      }
      
      override public function getVars() : Object
      {
         var _loc1_:Object = new Object();
         _loc1_.playerId = this.playerId;
         _loc1_.var_1 = this.trackType;
         _loc1_.var_2 = this.accountID;
         _loc1_.var_3 = this.store;
         _loc1_.var_data = this.deviceInfo;
         return _loc1_;
      }
   }
}

