package com.goodgamestudios.galaxy.controller.serverCommands.battle
{
   import com.goodgamestudios.commanding.CommandController;
   import com.goodgamestudios.galaxy.constants.Constants_CliendCommands;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   import com.goodgamestudios.galaxy.constants.shared.ErrorCodes;
   import com.goodgamestudios.galaxy.controller.serverCommands.GalaxyCommand;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   
   public class BWECommand extends GalaxyCommand
   {
      
      public function BWECommand()
      {
         super();
      }
      
      override protected function get cmdId() : String
      {
         return Constants_SFCommands.S2C_BATTLE_WAVE_END;
      }
      
      override public function executeCommand(param1:int, param2:Array) : Boolean
      {
         switch(param1)
         {
            case ErrorCodes.ALL_OK:
               GalaxyModel.battleData.executeActionCommand(this.cmdId,null);
               break;
            default:
               showErrorDialog(param1,param2);
         }
         return false;
      }
      
      override protected function onCloseErrorDialog(param1:Object = null) : void
      {
         CommandController.instance.executeCommand(Constants_CliendCommands.COMMAND_JOIN_STATION,[GalaxyModel.userData.stationList.lastViewedStationId]);
      }
   }
}

