package com.goodgamestudios.externalLogging.logObjects
{
   import com.goodgamestudios.externalLogging.LoggingConstants;
   import flash.net.URLRequest;
   
   public class IOErrorLO extends AbstractLogObject
   {
      
      public function IOErrorLO(param1:URLRequest, param2:int, param3:String = "")
      {
         super(LoggingConstants.IO_ERROR,LoggingConstants.LOGGING_TYPE_ERROR);
         logData[LoggingConstants.PARAM_URL] = param1.url;
         if(param1.data)
         {
            logData[LoggingConstants.PARAM_REQUEST_DATA] = param1.data[param3];
         }
         logData[LoggingConstants.PARAM_SUB_ERROR_ID] = param2;
      }
   }
}

