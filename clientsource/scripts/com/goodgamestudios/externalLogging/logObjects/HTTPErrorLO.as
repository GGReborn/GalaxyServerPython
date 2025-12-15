package com.goodgamestudios.externalLogging.logObjects
{
   import com.goodgamestudios.externalLogging.LoggingConstants;
   import flash.events.HTTPStatusEvent;
   import flash.net.URLRequest;
   
   public final class HTTPErrorLO extends AbstractLogObject
   {
      
      public function HTTPErrorLO(param1:HTTPStatusEvent, param2:URLRequest, param3:int, param4:String = "")
      {
         super(LoggingConstants.HTTP_ERROR,LoggingConstants.LOGGING_TYPE_ERROR);
         logData[LoggingConstants.PARAM_HTTP_CODE] = param1.status;
         logData[LoggingConstants.PARAM_SUB_ERROR_ID] = param3;
         logData[LoggingConstants.PARAM_URL] = param2.url;
         logData[LoggingConstants.PARAM_REQUEST_DATA] = param2.data[param4];
      }
   }
}

