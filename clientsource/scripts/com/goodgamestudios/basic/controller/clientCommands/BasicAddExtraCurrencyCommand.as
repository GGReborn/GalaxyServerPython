package com.goodgamestudios.basic.controller.clientCommands
{
   import com.goodgamestudios.basic.EnvGlobalsHandler;
   import com.goodgamestudios.basic.IEnvironmentGlobals;
   import com.goodgamestudios.basic.model.BasicModel;
   import com.goodgamestudios.basic.view.BasicLayoutManager;
   import com.goodgamestudios.commanding.SimpleCommand;
   import com.goodgamestudios.constants.PaymentConstants;
   import com.goodgamestudios.language.countryMapper.GGSCountryController;
   import com.goodgamestudios.tracking.GamePaymentShopClickEvent;
   import com.goodgamestudios.tracking.TrackingCache;
   import flash.external.ExternalInterface;
   import flash.net.URLRequest;
   import flash.net.navigateToURL;
   
   public class BasicAddExtraCurrencyCommand extends SimpleCommand
   {
      
      protected var paymentHash:String;
      
      protected var clientTime:Number;
      
      public function BasicAddExtraCurrencyCommand()
      {
         super();
      }
      
      override public function execute(param1:Object = null) : void
      {
         this.clientTime = this.currentUnixTime;
         this.executeGamePaymentShopClickEvent();
         if(!param1)
         {
            param1 = "";
         }
         this.paymentHash = param1.toString();
         this.layoutManager.revertFullscreen();
         if(this.env.requestPayByJS)
         {
            this.onOpenPaymentByJS();
         }
         else
         {
            this.onOpenPayment();
         }
      }
      
      protected function onOpenPaymentByJS() : void
      {
         if(!ExternalInterface.available)
         {
            return;
         }
         try
         {
            ExternalInterface.call("requestPayment");
         }
         catch(error:SecurityError)
         {
            throw new Error("external interface not available");
         }
      }
      
      protected function onOpenPayment() : void
      {
         var urlRequest:URLRequest = null;
         try
         {
            urlRequest = PaymentConstants.getPaymentURLRequest(GGSCountryController.instance.currentCountry.ggsLanguageCode,this.env.gameId,this.env.networkId,BasicModel.instanceProxy.selectedInstanceVO.instanceId,this.paymentHash,this.clientTime.toString());
            navigateToURL(urlRequest,"_blank");
         }
         catch(e:Error)
         {
            throw new Error("navigateToURL error");
         }
      }
      
      protected function executeGamePaymentShopClickEvent() : void
      {
         var _loc1_:GamePaymentShopClickEvent = null;
         if(!EnvGlobalsHandler.globals.isLocal)
         {
            _loc1_ = TrackingCache.getInstance().getEvent(GamePaymentShopClickEvent.EVENT_ID) as GamePaymentShopClickEvent;
            _loc1_.gameId = EnvGlobalsHandler.globals.gameId;
            _loc1_.networkId = EnvGlobalsHandler.globals.networkId;
            _loc1_.instanceId = BasicModel.instanceProxy.selectedInstanceVO.instanceId;
            _loc1_.playerId = BasicModel.userData.playerID;
            _loc1_.shopId = this.clientTime;
            TrackingCache.getInstance().sendEvent(GamePaymentShopClickEvent.EVENT_ID);
         }
      }
      
      private function get currentUnixTime() : Number
      {
         var _loc1_:Date = new Date();
         return Date.UTC(_loc1_.getUTCFullYear(),_loc1_.getUTCMonth(),_loc1_.getUTCDate(),_loc1_.getUTCHours(),_loc1_.getUTCMinutes(),_loc1_.getUTCSeconds(),_loc1_.getUTCMilliseconds()).valueOf();
      }
      
      protected function get layoutManager() : BasicLayoutManager
      {
         return BasicLayoutManager.getInstance();
      }
      
      protected function get env() : IEnvironmentGlobals
      {
         return EnvGlobalsHandler.globals;
      }
   }
}

