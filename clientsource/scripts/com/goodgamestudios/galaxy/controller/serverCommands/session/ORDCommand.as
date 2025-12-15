package com.goodgamestudios.galaxy.controller.serverCommands.session
{
   import com.adobe.serialization.json.JSON;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   import com.goodgamestudios.galaxy.constants.shared.ErrorCodes;
   import com.goodgamestudios.galaxy.controller.serverCommands.GalaxyCommand;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   
   public class ORDCommand extends GalaxyCommand
   {
      
      public function ORDCommand()
      {
         super();
      }
      
      override protected function get cmdId() : String
      {
         return Constants_SFCommands.S2C_ONLINE_TIME_REWARD_DATA;
      }
      
      override public function executeCommand(param1:int, param2:Array) : Boolean
      {
         var _loc3_:Object = null;
         switch(param1)
         {
            case ErrorCodes.ALL_OK:
               _loc3_ = com.adobe.serialization.json.JSON.decode(param2.shift());
               GalaxyModel.sessionData.parseOnlineTimeRewardData(_loc3_);
               break;
            case ErrorCodes.NO_MORE_ONLINE_TIME_REWARDS:
               break;
            default:
               showErrorDialog(param1,param2);
         }
         return false;
      }
   }
}

