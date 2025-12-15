package com.goodgamestudios.galaxy.controller.serverCommands.ingameevents
{
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   import com.goodgamestudios.galaxy.constants.shared.ErrorCodes;
   import com.goodgamestudios.galaxy.controller.serverCommands.GalaxyCommand;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   
   public class IEWCCommand extends GalaxyCommand
   {
      
      public function IEWCCommand()
      {
         super();
      }
      
      override protected function get cmdId() : String
      {
         return Constants_SFCommands.S2C_INGAMEEVENT_WRACKEDCARRIER_CONFIRM;
      }
      
      override public function executeCommand(param1:int, param2:Array) : Boolean
      {
         switch(param1)
         {
            case ErrorCodes.ALL_OK:
               GalaxyModel.eventMovingData.destroySpaceMovings();
               break;
            default:
               showErrorDialog(param1,param2);
         }
         return false;
      }
   }
}

