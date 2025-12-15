package com.goodgamestudios.galaxy.controller.serverCommands.account
{
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   import com.goodgamestudios.galaxy.constants.shared.ErrorCodes;
   import com.goodgamestudios.galaxy.controller.serverCommands.GalaxyCommand;
   
   public class BRPCommand extends GalaxyCommand
   {
      
      public function BRPCommand()
      {
         super();
      }
      
      override protected function get cmdId() : String
      {
         return Constants_SFCommands.S2C_BUG_REPORT;
      }
      
      override public function executeCommand(param1:int, param2:Array) : Boolean
      {
         switch(param1)
         {
            case ErrorCodes.ALL_OK:
         }
         return false;
      }
   }
}

