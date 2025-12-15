package com.goodgamestudios.tracking
{
   public class FirstLoaderEvent extends BasicTrackingEvent
   {
      
      public static const EVENT_ID:int = 62;
      
      public var gameId:int;
      
      public var firstLoaderVersion:String;
      
      public var firstLoaderReferer:String;
      
      public function FirstLoaderEvent(param1:String)
      {
         super(param1);
      }
      
      override public function getVars() : Object
      {
         var _loc1_:Object = new Object();
         _loc1_.gameId = this.gameId;
         _loc1_.var_1 = this.firstLoaderVersion;
         _loc1_.var_data = this.firstLoaderReferer;
         return _loc1_;
      }
   }
}

