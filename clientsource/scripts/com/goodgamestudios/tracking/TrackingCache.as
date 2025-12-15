package com.goodgamestudios.tracking
{
   import com.adobe.serialization.json.JSON;
   import com.goodgamestudios.utils.DictionaryUtil;
   import flash.net.URLRequest;
   import flash.net.URLRequestMethod;
   import flash.net.URLVariables;
   import flash.utils.Dictionary;
   
   public class TrackingCache
   {
      
      private static var trackingCache:TrackingCache;
      
      public static const VERSION:String = "$Id: TrackingCache.as 6124 2013-05-29 14:57:49Z grupinski $";
      
      public var currentCache:Dictionary;
      
      protected var gameId:int = 0;
      
      protected var referer:String = "";
      
      protected var accountId:String = "";
      
      protected var networkId:int = 0;
      
      protected var distributorId:int = 0;
      
      protected var language:String = "";
      
      protected var _instanceId:int = 0;
      
      protected var _isInitialized:Boolean = false;
      
      private var _trackedGameStates:Dictionary;
      
      public var _isJsonEncodedTrackingUsed:Boolean;
      
      private var _trackingLoader:TrackingLoader;
      
      public function TrackingCache()
      {
         super();
         this.currentCache = new Dictionary();
         this._trackedGameStates = new Dictionary();
      }
      
      public static function getInstance() : TrackingCache
      {
         if(!trackingCache)
         {
            trackingCache = new TrackingCache();
         }
         return trackingCache;
      }
      
      public function init(param1:int, param2:int, param3:String, param4:String, param5:String) : void
      {
         this.gameId = param1;
         this.networkId = param2;
         this.referer = param3;
         this.language = param5;
         this.accountId = param4;
         this.currentCache[ImpressionTrackingEvent.EVENT_ID] = new ImpressionTrackingEvent(param3);
         this.currentCache[ConnectionTrackingEvent.EVENT_ID] = new ConnectionTrackingEvent(param3);
         this.currentCache[FirstInstanceTrackingEvent.EVENT_ID] = new FirstInstanceTrackingEvent(param3);
         this.currentCache[ClientLoadTrackingEvent.EVENT_ID] = new ClientLoadTrackingEvent(param3);
         this.currentCache[ABTestTimeoutTrackingEvent.EVENT_ID] = new ABTestTimeoutTrackingEvent(param3);
         this.currentCache[WorldAssignmentTrackingEvent.EVENT_ID] = new WorldAssignmentTrackingEvent(param3);
         this.currentCache[PackageDownloadEvent.EVENT_ID] = new PackageDownloadEvent(param3);
         this.currentCache[ProfilingTrackingEvent.EVENT_ID] = new ProfilingTrackingEvent(param3);
         this.currentCache[FirstLoaderEvent.EVENT_ID] = new FirstLoaderEvent(param3);
         this.currentCache[GamePaymentShopClickEvent.EVENT_ID] = new GamePaymentShopClickEvent(param3);
         this.currentCache[OpenAfterPushNotificationTrackingEvent.EVENT_ID] = new OpenAfterPushNotificationTrackingEvent(param3);
         this.currentCache[MobileDeviceInformationTrackingEvent.EVENT_ID] = new MobileDeviceInformationTrackingEvent(param3);
         this.currentCache[MobileUserRatingTrackingEvent.EVENT_ID] = new MobileUserRatingTrackingEvent(param3);
         this._isInitialized = true;
      }
      
      public function registerEvent(param1:int, param2:Class) : BasicTrackingEvent
      {
         this.currentCache[param1] = new param2(this.referer);
         return this.currentCache[param1] as BasicTrackingEvent;
      }
      
      public function getEvent(param1:int) : BasicTrackingEvent
      {
         return this.currentCache[param1];
      }
      
      public function sendEvent(param1:int) : Boolean
      {
         if(!this.isInitialized)
         {
            return false;
         }
         if(!this.isRequestAllowed(param1))
         {
            return false;
         }
         this.executeDefaultTrackingRequest(param1);
         return true;
      }
      
      private function isRequestAllowed(param1:int) : Boolean
      {
         var _loc2_:String = null;
         if(param1 == FirstInstanceTrackingEvent.EVENT_ID)
         {
            _loc2_ = FirstInstanceTrackingEvent(this.currentCache[param1]).gameState;
            if(!DictionaryUtil.containsKey(this._trackedGameStates,_loc2_))
            {
               this._trackedGameStates[_loc2_] = _loc2_;
               return true;
            }
            return false;
         }
         return true;
      }
      
      private function executeDefaultTrackingRequest(param1:int) : void
      {
         var _loc2_:URLRequest = null;
         if(this._isJsonEncodedTrackingUsed)
         {
            _loc2_ = this.composeTrackingURLRequestJsonEncoded(param1,TrackingConstants.JSON_ENCODED_TRACKING_URL);
         }
         else
         {
            _loc2_ = this.composeTrackingURLRequest(param1,TrackingConstants.DEFAULT_TRACKING_URL);
         }
         this.executeTrackingRequest(_loc2_);
      }
      
      private function composeTrackingURLRequestJsonEncoded(param1:int, param2:String) : URLRequest
      {
         var _loc3_:URLRequest = new URLRequest(param2);
         var _loc4_:BasicTrackingEvent = this.currentCache[param1] as BasicTrackingEvent;
         var _loc5_:Object = _loc4_.getVars();
         var _loc6_:Object = {};
         _loc5_.eventId = param1;
         _loc5_.gameId = this.gameId;
         _loc5_.networkId = this.networkId;
         _loc5_.accountId = this.accountId;
         _loc5_.lang = this.language;
         _loc5_.instanceId = this._instanceId;
         _loc6_.payload_encoding = "string";
         _loc6_.routing_key = "tracking." + _loc5_.eventId + "." + _loc5_.gameId + "." + _loc5_.networkId + "." + _loc5_.instanceId;
         _loc6_.vhost = "tracking";
         _loc6_.properties = {};
         _loc6_.payload = com.adobe.serialization.json.JSON.encode(_loc5_);
         _loc3_.data = com.adobe.serialization.json.JSON.encode(_loc6_);
         _loc3_.method = URLRequestMethod.POST;
         return _loc3_;
      }
      
      private function composeTrackingURLRequest(param1:int, param2:String) : URLRequest
      {
         var _loc3_:URLRequest = new URLRequest(param2);
         var _loc4_:BasicTrackingEvent = this.currentCache[param1] as BasicTrackingEvent;
         var _loc5_:URLVariables = _loc4_.getURLVariables();
         _loc5_.eventId = param1;
         _loc5_.gameId = this.gameId;
         _loc5_.networkId = this.networkId;
         _loc5_.accountId = this.accountId;
         _loc5_.instanceId = this._instanceId;
         _loc5_.lang = this.language;
         _loc3_.data = _loc5_;
         _loc3_.method = URLRequestMethod.POST;
         return _loc3_;
      }
      
      private function executeTrackingRequest(param1:URLRequest) : void
      {
         var trackingRequest:URLRequest = param1;
         if(!trackingRequest)
         {
            return;
         }
         try
         {
            this._trackingLoader = new TrackingLoader(trackingRequest);
         }
         catch(e:Error)
         {
         }
      }
      
      public function get instanceId() : int
      {
         return this._instanceId;
      }
      
      public function set instanceId(param1:int) : void
      {
         this._instanceId = param1;
      }
      
      public function get isInitialized() : Boolean
      {
         return this._isInitialized;
      }
      
      public function get trackedGameStates() : Dictionary
      {
         return this._trackedGameStates;
      }
   }
}

