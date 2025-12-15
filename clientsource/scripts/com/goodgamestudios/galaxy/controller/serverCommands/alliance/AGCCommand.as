package com.goodgamestudios.galaxy.controller.serverCommands.alliance
{
   import com.adobe.serialization.json.JSON;
   import com.goodgamestudios.commanding.CommandController;
   import com.goodgamestudios.galaxy.constants.Constants_CliendCommands;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   import com.goodgamestudios.galaxy.constants.shared.ErrorCodes;
   import com.goodgamestudios.galaxy.controller.serverCommands.GalaxyCommand;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   
   public class AGCCommand extends GalaxyCommand
   {
      
      public function AGCCommand()
      {
         super();
      }
      
      override protected function get cmdId() : String
      {
         return Constants_SFCommands.S2C_ALLIANCE_GET_CHAT_MESSAGE;
      }
      
      override public function executeCommand(param1:int, param2:Array) : Boolean
      {
         switch(param1)
         {
            case ErrorCodes.ALL_OK:
               GalaxyModel.chatData.parseAGC(com.adobe.serialization.json.JSON.decode(param2.shift()));
               break;
            case ErrorCodes.USAGE_OF_BADWORDS:
               CommandController.instance.executeCommand(Constants_CliendCommands.COMMAND_BADWORD_EXECUTE,[param2]);
               break;
            default:
               showErrorDialog(param1,param2);
         }
         return false;
      }
   }
}

