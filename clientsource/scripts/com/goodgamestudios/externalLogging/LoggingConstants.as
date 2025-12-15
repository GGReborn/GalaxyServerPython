package com.goodgamestudios.externalLogging
{
   public class LoggingConstants
   {
      
      public static const LOG_LOADER_NAME:String = "logLoader";
      
      public static const LOG_API_URL:String = "http://logging.goodgamestudios.com";
      
      public static const LOGGING_TYPE_ERROR:uint = 3;
      
      public static const LOGGING_TYPE_LOG:uint = 7;
      
      public static const SECURITY_ERROR:int = 1;
      
      public static const GENERAL_LOADER_SECURITY_ERROR:int = 1001;
      
      public static const GENERAL_TRACKING_SECURITY_ERROR:int = 1002;
      
      public static const UNCAUGHT_EXCEPTION:int = 2;
      
      public static const IO_ERROR:int = 3;
      
      public static const GENERAL_LOADER_IO_ERROR:int = 3001;
      
      public static const GENERAL_TRACKING_IO_ERROR:int = 3002;
      
      public static const COOKIE_ERROR:int = 4;
      
      public static const GENERAL_ACCOUNT_COOKIE_ERROR:int = 4001;
      
      public static const GENERAL_NETWORK_COOKIE_ERROR:int = 4002;
      
      public static const HTTP_ERROR:int = 9;
      
      public static const GENERAL_TRACKING_HTTP_ERROR:int = 9001;
      
      public static const GENERAL_TRACKING_SERVER_HTTP_ERROR:int = 9002;
      
      public static const VERSION_ERROR:int = 10;
      
      public static const OLD_CLIENT_VERSION_ERROR:int = 10001;
      
      public static const INSTANCE_ERROR:int = 12;
      
      public static const NO_INSTANCES_FOR_CURRENT_COUNTRY_FOUND:int = 12001;
      
      public static const CONNECT_TO_INSTANCE_NULL:int = 12002;
      
      public static const SERVER_ERROR:int = 13;
      
      public static const CONNECT_FAILED:int = 13001;
      
      public static const CONNECTION_LOST:int = 13002;
      
      public static const INVALID_LOGIN_FIELD_LOG:int = 3;
      
      public static const JAVASCRIPT_READ_URL_PARAMETERS_FAILED_LOG:int = 12;
      
      public static const PARAM_LOG_TYPE:String = "type";
      
      public static const PARAM_LOG_EVENT_ID:String = "eventId";
      
      public static const PARAM_HTTP_REFERER:String = "http_referer";
      
      public static const PARAM_GAME_ID:String = "gameId";
      
      public static const PARAM_NETWORK_ID:String = "networkId";
      
      public static const PARAM_INSTANCE:String = "instance";
      
      public static const PARAM_COUNTRY_CODE:String = "countryCode";
      
      public static const PARAM_ACCOUNT_ID:String = "accountId";
      
      public static const PARAM_PLAYER_ID:String = "playerId";
      
      public static const PARAM_IS_FIRST_VISIT_OF_GGS:String = "isFirstVisitOfGGS";
      
      public static const PARAM_SERVER_VERSION:String = "serverVersion";
      
      public static const PARAM_CLIENT_VERSION:String = "clientVersion";
      
      public static const PARAM_URL:String = "url";
      
      public static const PARAM_SUB_ERROR_ID:String = "subErrorId";
      
      public static const PARAM_HTTP_CODE:String = "httpCode";
      
      public static const PARAM_HTTP_USER_AGENT:String = "http_user_agent";
      
      public static const PARAM_UTC_TIME_STAMP:String = "utcTimeStamp";
      
      public static const PARAM_LANGUAGE_CODE:String = "selectedLanguage";
      
      public static const PARAM_REQUEST_DATA:String = "requestData";
      
      public static const PARAM_CONNECTION_IP:String = "connection_ip";
      
      public static const PARAM_CONNECTION_PORT:String = "connection_port";
      
      public static const PARAM_USER_DATA:String = "user_data";
      
      public static const PARAM_CDN:String = "cdn";
      
      public function LoggingConstants()
      {
         super();
      }
   }
}

