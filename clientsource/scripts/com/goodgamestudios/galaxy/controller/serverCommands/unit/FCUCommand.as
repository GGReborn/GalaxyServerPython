package com.goodgamestudios.galaxy.controller.serverCommands.unit
{
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   import com.goodgamestudios.galaxy.constants.shared.ErrorCodes;
   import com.goodgamestudios.galaxy.controller.serverCommands.GalaxyCommand;
   
   public class FCUCommand extends GalaxyCommand
   {
      
      public function FCUCommand()
      {
         super();
      }
      
      override protected function get cmdId() : String
      {
         return Constants_SFCommands.S2C_FAST_COMPLETE_UNIT;
      }
      
      override public function executeCommand(param1:int, param2:Array) : Boolean
      {
         switch(param1)
         {
            case ErrorCodes.ALL_OK:
            case ErrorCodes.GENERAL_ERROR:
               break;
            default:
               showErrorDialog(param1,param2);
         }
         return false;
      }
   }
}

