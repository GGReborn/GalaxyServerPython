package com.goodgamestudios.galaxy.controller.serverCommands.alliance
{
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   import com.goodgamestudios.galaxy.constants.shared.ErrorCodes;
   import com.goodgamestudios.galaxy.controller.commandVO.alliance.C2SAllianceOwnInfoVO;
   import com.goodgamestudios.galaxy.controller.serverCommands.GalaxyCommand;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   
   public class ARDCommand extends GalaxyCommand
   {
      
      public function ARDCommand()
      {
         super();
      }
      
      override protected function get cmdId() : String
      {
         return Constants_SFCommands.S2C_ALLIANCE_RESOURCE_DONATION;
      }
      
      override public function executeCommand(param1:int, param2:Array) : Boolean
      {
         switch(param1)
         {
            case ErrorCodes.ALL_OK:
               GalaxyModel.ownAllianceData.parseARD();
               GalaxyModel.smartfoxClient.sendCommandVO(new C2SAllianceOwnInfoVO());
               break;
            default:
               showErrorDialog(param1,param2);
         }
         return false;
      }
   }
}

