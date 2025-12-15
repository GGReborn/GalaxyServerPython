package com.goodgamestudios.galaxy.controller.serverCommands.message
{
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   import com.goodgamestudios.galaxy.constants.shared.ErrorCodes;
   import com.goodgamestudios.galaxy.controller.serverCommands.GalaxyCommand;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   
   public class NMNCommand extends GalaxyCommand
   {
      
      public function NMNCommand()
      {
         super();
      }
      
      override protected function get cmdId() : String
      {
         return Constants_SFCommands.S2C_NEW_MESSAGE_NOTIFICATION;
      }
      
      override public function executeCommand(param1:int, param2:Array) : Boolean
      {
         switch(param1)
         {
            case ErrorCodes.ALL_OK:
               GalaxyModel.messageData.parseNMN();
               break;
            default:
               showErrorDialog(param1,param2);
         }
         return false;
      }
   }
}

