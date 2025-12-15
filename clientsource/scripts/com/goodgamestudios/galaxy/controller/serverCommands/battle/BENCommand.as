package com.goodgamestudios.galaxy.controller.serverCommands.battle
{
   import com.adobe.serialization.json.JSON;
   import com.goodgamestudios.commanding.CommandController;
   import com.goodgamestudios.galaxy.constants.Constants_CliendCommands;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   import com.goodgamestudios.galaxy.constants.shared.ErrorCodes;
   import com.goodgamestudios.galaxy.controller.serverCommands.GalaxyCommand;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   
   public class BENCommand extends GalaxyCommand
   {
      
      public function BENCommand()
      {
         super();
      }
      
      override protected function get cmdId() : String
      {
         return Constants_SFCommands.S2C_BATTLE_END;
      }
      
      override public function executeCommand(param1:int, param2:Array) : Boolean
      {
         var _loc3_:String = null;
         var _loc4_:Object = null;
         switch(param1)
         {
            case ErrorCodes.ALL_OK:
               _loc3_ = param2.shift();
               _loc4_ = com.adobe.serialization.json.JSON.decode(_loc3_);
               GalaxyModel.battleData.executeActionCommand(this.cmdId,_loc4_);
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

