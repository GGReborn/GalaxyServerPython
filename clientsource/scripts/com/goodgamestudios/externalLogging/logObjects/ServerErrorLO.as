package com.goodgamestudios.externalLogging.logObjects
{
   import com.goodgamestudios.externalLogging.LoggingConstants;
   
   public class ServerErrorLO extends AbstractLogObject
   {
      
      public function ServerErrorLO(param1:int)
      {
         super(LoggingConstants.SERVER_ERROR,LoggingConstants.LOGGING_TYPE_ERROR);
         logData[LoggingConstants.PARAM_SUB_ERROR_ID] = param1;
      }
   }
}

