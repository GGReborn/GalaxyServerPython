package com.goodgamestudios.basic.event
{
   import flash.events.Event;
   
   public class BasicPaymentEvent extends Event
   {
      
      public static const PAYMENT_HASH_CHANGED:String = "paymentHashChanged";
      
      public function BasicPaymentEvent(param1:String, param2:Boolean = false, param3:Boolean = false)
      {
         super(param1,param2,param3);
      }
   }
}

