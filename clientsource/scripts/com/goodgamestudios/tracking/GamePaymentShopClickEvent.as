package com.goodgamestudios.tracking
{
   public class GamePaymentShopClickEvent extends BasicTrackingEvent
   {
      
      public static const EVENT_ID:int = 67;
      
      public var gameId:int;
      
      public var networkId:int;
      
      public var instanceId:int;
      
      public var playerId:int;
      
      public var shopId:Number;
      
      public function GamePaymentShopClickEvent(param1:String)
      {
         super(param1);
      }
      
      override public function getVars() : Object
      {
         var _loc1_:Object = new Object();
         _loc1_.gameId = this.gameId;
         _loc1_.networkId = this.networkId;
         _loc1_.instanceId = this.instanceId;
         _loc1_.playerId = this.playerId;
         _loc1_.var_1 = this.shopId;
         _loc1_.date = (this.shopId / 1000).toFixed();
         return _loc1_;
      }
   }
}

