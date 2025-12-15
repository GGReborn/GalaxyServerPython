package com.goodgamestudios.externalLogging
{
   import com.goodgamestudios.externalLogging.logObjects.AbstractLogObject;
   import com.goodgamestudios.loading.GoodgameLoader;
   import flash.net.URLRequest;
   import flash.net.URLRequestMethod;
   import flash.utils.getTimer;
   
   public final class ExternalLog
   {
      
      private static var _logInstance:ExternalLog;
      
      public static var referrer:String = "no referrer set";
      
      public static var gameId:int = -9999;
      
      public static var networkId:int = -9999;
      
      public static var instance:int = -9999;
      
      public static var playerId:int = -9999;
      
      public static var accountId:String = "-9999";
      
      public static var countryCode:String = "undefined";
      
      public static var selectedLanguage:String = "undefined";
      
      public static var languageCode:String = "undefined";
      
      public static var isFirstVisitOfGGS:Boolean = false;
      
      private var requestLoader:GoodgameLoader;
      
      public function ExternalLog()
      {
         super();
      }
      
      public static function get logger() : ExternalLog
      {
         if(!_logInstance)
         {
            _logInstance = new ExternalLog();
         }
         return _logInstance;
      }
      
      public function log(param1:AbstractLogObject) : void
      {
         param1.logData[LoggingConstants.PARAM_LANGUAGE_CODE] = languageCode;
         param1.logData[LoggingConstants.PARAM_HTTP_REFERER] = referrer;
         param1.logData[LoggingConstants.PARAM_GAME_ID] = gameId;
         param1.logData[LoggingConstants.PARAM_NETWORK_ID] = networkId;
         param1.logData[LoggingConstants.PARAM_INSTANCE] = instance;
         param1.logData[LoggingConstants.PARAM_COUNTRY_CODE] = countryCode;
         param1.logData[LoggingConstants.PARAM_ACCOUNT_ID] = accountId;
         param1.logData[LoggingConstants.PARAM_PLAYER_ID] = playerId;
         param1.logData[LoggingConstants.PARAM_IS_FIRST_VISIT_OF_GGS] = isFirstVisitOfGGS;
         if(this.requestLoader == null)
         {
            this.requestLoader = new GoodgameLoader(LoggingConstants.LOG_LOADER_NAME,false);
         }
         var _loc2_:URLRequest = new URLRequest(LoggingConstants.LOG_API_URL);
         _loc2_.method = URLRequestMethod.POST;
         _loc2_.data = param1.logData;
         this.requestLoader.addURLRequest(_loc2_.url + " " + getTimer(),_loc2_);
      }
   }
}

