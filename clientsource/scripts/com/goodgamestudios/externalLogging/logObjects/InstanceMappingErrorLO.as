package com.goodgamestudios.externalLogging.logObjects
{
   import com.goodgamestudios.externalLogging.LoggingConstants;
   
   public class InstanceMappingErrorLO extends AbstractLogObject
   {
      
      public function InstanceMappingErrorLO(param1:int)
      {
         super(LoggingConstants.INSTANCE_ERROR,LoggingConstants.LOGGING_TYPE_ERROR);
         logData[LoggingConstants.PARAM_SUB_ERROR_ID] = param1;
      }
   }
}

