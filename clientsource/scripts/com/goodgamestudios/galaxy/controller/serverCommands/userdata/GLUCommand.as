package com.goodgamestudios.galaxy.controller.serverCommands.userdata
{
   import com.adobe.serialization.json.JSON;
   import com.goodgamestudios.basic.controller.BasicController;
   import com.goodgamestudios.commanding.CommandController;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   import com.goodgamestudios.galaxy.constants.GalaxyGameStates;
   import com.goodgamestudios.galaxy.constants.shared.ErrorCodes;
   import com.goodgamestudios.galaxy.controller.serverCommands.GalaxyCommand;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   
   public class GLUCommand extends GalaxyCommand
   {
      
      public function GLUCommand()
      {
         super();
      }
      
      override protected function get cmdId() : String
      {
         return Constants_SFCommands.S2C_LEVEL_UP;
      }
      
      override public function executeCommand(param1:int, param2:Array) : Boolean
      {
         var _loc3_:Object = null;
         var _loc4_:int = 0;
         switch(param1)
         {
            case ErrorCodes.ALL_OK:
               _loc3_ = com.adobe.serialization.json.JSON.decode(param2.shift());
               GalaxyModel.userData.parse_GLU(_loc3_);
               _loc4_ = int(_loc3_.L);
               CommandController.instance.executeCommand(BasicController.COMMAND_USERTUNNEL_STATE,GalaxyGameStates.LEVEL_UP + _loc4_);
               break;
            default:
               showErrorDialog(param1,param2);
         }
         return false;
      }
   }
}

