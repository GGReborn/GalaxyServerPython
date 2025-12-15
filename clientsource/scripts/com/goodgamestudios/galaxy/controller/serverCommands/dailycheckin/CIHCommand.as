package com.goodgamestudios.galaxy.controller.serverCommands.dailycheckin
{
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   import com.goodgamestudios.galaxy.constants.shared.ErrorCodes;
   import com.goodgamestudios.galaxy.controller.serverCommands.GalaxyCommand;
   
   public class CIHCommand extends GalaxyCommand
   {
      
      public function CIHCommand()
      {
         super();
      }
      
      override protected function get cmdId() : String
      {
         return Constants_SFCommands.S2C_CHECKIN_CHECKIN;
      }
      
      override public function executeCommand(param1:int, param2:Array) : Boolean
      {
         switch(param1)
         {
            case ErrorCodes.ALL_OK:
               break;
            default:
               showErrorDialog(param1,param2);
         }
         return false;
      }
   }
}

