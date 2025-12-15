package com.goodgamestudios.galaxy.controller.serverCommands.research
{
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   import com.goodgamestudios.galaxy.constants.shared.ErrorCodes;
   import com.goodgamestudios.galaxy.controller.serverCommands.GalaxyCommand;
   
   public class CRSCommand extends GalaxyCommand
   {
      
      public function CRSCommand()
      {
         super();
      }
      
      override protected function get cmdId() : String
      {
         return Constants_SFCommands.S2C_CANCEL_RESEARCH;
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

