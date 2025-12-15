package com.goodgamestudios.basic.controller
{
   import com.goodgamestudios.basic.EnvGlobalsHandler;
   import com.goodgamestudios.basic.IEnvironmentGlobals;
   import com.goodgamestudios.basic.event.BasicPaymentEvent;
   import com.goodgamestudios.basic.model.BasicModel;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public final class PaymentHashRefresher
   {
      
      private const PAYMENT_HASH_EXPIRATION_TIME:Number = 900000;
      
      private const PAYMENT_HASH_REQUEST_TIMEOUT:Number = 30000;
      
      private var isRunning:Boolean = false;
      
      private var isWaitingForResponse:Boolean = false;
      
      private var hashExpirationTimer:Timer = new Timer(this.PAYMENT_HASH_EXPIRATION_TIME,1);
      
      private var requestTimeoutTimer:Timer = new Timer(this.PAYMENT_HASH_REQUEST_TIMEOUT,1);
      
      public function PaymentHashRefresher()
      {
         super();
      }
      
      public function stopRefreshing() : void
      {
         this.isRunning = false;
         BasicController.getInstance().removeEventListener(BasicPaymentEvent.PAYMENT_HASH_CHANGED,this.onHashChanged);
         this.hashExpirationTimer.stop();
      }
      
      public function resetAndStartRefreshing() : void
      {
         this.stopRefreshing();
         this.startRefreshing();
      }
      
      public function startRefreshing() : void
      {
         if(!this.isRunning)
         {
            this.isRunning = true;
            BasicController.getInstance().addEventListener(BasicPaymentEvent.PAYMENT_HASH_CHANGED,this.onHashChanged);
            this.requestNewHash();
         }
      }
      
      private function resetAndStartExpirationTimer() : void
      {
         if(this.env.useShortPaymentHashValidity && this.isRunning)
         {
            this.hashExpirationTimer.removeEventListener(TimerEvent.TIMER_COMPLETE,this.onHashExpired);
            this.hashExpirationTimer.addEventListener(TimerEvent.TIMER_COMPLETE,this.onHashExpired);
            this.hashExpirationTimer.reset();
            this.hashExpirationTimer.start();
         }
      }
      
      private function requestNewHash() : void
      {
         this.isWaitingForResponse = true;
         this.requestTimeoutTimer.removeEventListener(TimerEvent.TIMER_COMPLETE,this.onResponseTimeout);
         this.requestTimeoutTimer.addEventListener(TimerEvent.TIMER_COMPLETE,this.onResponseTimeout);
         this.requestTimeoutTimer.reset();
         this.requestTimeoutTimer.start();
         BasicModel.smartfoxClient.sendMessage(BasicSmartfoxConstants.C2S_NEW_CASH_HASH,[]);
      }
      
      private function onHashExpired(param1:TimerEvent) : void
      {
         if(this.isRunning)
         {
            this.requestNewHash();
         }
      }
      
      private function onResponseTimeout(param1:TimerEvent) : void
      {
         if(this.isWaitingForResponse)
         {
            this.requestNewHash();
         }
      }
      
      private function onHashChanged(param1:BasicPaymentEvent) : void
      {
         if(this.isWaitingForResponse)
         {
            this.isWaitingForResponse = false;
            this.requestTimeoutTimer.stop();
         }
         this.resetAndStartExpirationTimer();
      }
      
      private function get env() : IEnvironmentGlobals
      {
         return EnvGlobalsHandler.globals;
      }
   }
}

