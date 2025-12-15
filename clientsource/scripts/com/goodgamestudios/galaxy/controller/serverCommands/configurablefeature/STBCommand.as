package com.goodgamestudios.galaxy.controller.serverCommands.configurablefeature
{
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   import com.goodgamestudios.galaxy.constants.shared.ErrorCodes;
   import com.goodgamestudios.galaxy.controller.serverCommands.GalaxyCommand;
   
   public class STBCommand extends GalaxyCommand
   {
      
      public function STBCommand()
      {
         super();
      }
      
      override protected function get cmdId() : String
      {
         return Constants_SFCommands.S2C_STARTERPACKET_BUY;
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

