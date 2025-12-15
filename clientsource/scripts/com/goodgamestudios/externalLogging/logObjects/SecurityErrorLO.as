package com.goodgamestudios.externalLogging.logObjects
{
   import com.goodgamestudios.externalLogging.LoggingConstants;
   import flash.net.URLRequest;
   
   public class SecurityErrorLO extends AbstractLogObject
   {
      
      public function SecurityErrorLO(param1:URLRequest, param2:int, param3:String = "")
      {
         super(LoggingConstants.SECURITY_ERROR,LoggingConstants.LOGGING_TYPE_ERROR);
         logData[LoggingConstants.PARAM_URL] = param1.url;
         logData[LoggingConstants.PARAM_REQUEST_DATA] = param1.data[param3];
         logData[LoggingConstants.PARAM_SUB_ERROR_ID] = param2;
      }
   }
}

