package com.goodgamestudios.externalLogging.logObjects
{
   import com.goodgamestudios.externalLogging.LoggingConstants;
   
   public final class VersionErrorLO extends AbstractLogObject
   {
      
      public function VersionErrorLO(param1:int, param2:int, param3:String, param4:String)
      {
         super(LoggingConstants.VERSION_ERROR,LoggingConstants.LOGGING_TYPE_ERROR);
         logData[LoggingConstants.PARAM_SERVER_VERSION] = param2;
         logData[LoggingConstants.PARAM_CLIENT_VERSION] = param3;
         logData[LoggingConstants.PARAM_SUB_ERROR_ID] = param1;
         logData[LoggingConstants.PARAM_CDN] = param4;
      }
   }
}

