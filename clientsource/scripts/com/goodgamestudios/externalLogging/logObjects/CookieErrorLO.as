package com.goodgamestudios.externalLogging.logObjects
{
   import com.goodgamestudios.externalLogging.LoggingConstants;
   
   public class CookieErrorLO extends AbstractLogObject
   {
      
      public function CookieErrorLO(param1:int)
      {
         super(LoggingConstants.COOKIE_ERROR,LoggingConstants.LOGGING_TYPE_ERROR);
         logData[LoggingConstants.PARAM_SUB_ERROR_ID] = param1;
      }
   }
}

