package com.goodgamestudios.externalLogging.logObjects
{
   import com.goodgamestudios.externalLogging.LoggingConstants;
   import com.goodgamestudios.misc.EnhancedDate;
   import flash.external.ExternalInterface;
   import flash.net.URLVariables;
   
   public class AbstractLogObject
   {
      
      public var logData:URLVariables;
      
      public function AbstractLogObject(param1:int, param2:int)
      {
         var dateNow:EnhancedDate;
         var logID:int = param1;
         var logType:int = param2;
         this.logData = new URLVariables();
         super();
         this.logData[LoggingConstants.PARAM_LOG_TYPE] = logType;
         this.logData[LoggingConstants.PARAM_LOG_EVENT_ID] = logID;
         if(ExternalInterface.available)
         {
            try
            {
               this.logData[LoggingConstants.PARAM_HTTP_USER_AGENT] = ExternalInterface.call("function getBrowser(){return navigator.userAgent;}");
            }
            catch(e:Error)
            {
            }
         }
         dateNow = new EnhancedDate();
         this.logData[LoggingConstants.PARAM_UTC_TIME_STAMP] = dateNow.getUTCTimestamp();
      }
   }
}

