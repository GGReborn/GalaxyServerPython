package com.goodgamestudios.galaxy.controller.serverCommands.alliance
{
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   import com.goodgamestudios.galaxy.constants.shared.ErrorCodes;
   import com.goodgamestudios.galaxy.controller.serverCommands.GalaxyCommand;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   
   public class ALMCommand extends GalaxyCommand
   {
      
      public function ALMCommand()
      {
         super();
      }
      
      override public function executeCommand(param1:int, param2:Array) : Boolean
      {
         switch(param1)
         {
            case ErrorCodes.ALL_OK:
               GalaxyModel.ownAllianceData.parseALM();
               break;
            default:
               showErrorDialog(param1,param2);
         }
         return false;
      }
      
      override protected function get cmdId() : String
      {
         return Constants_SFCommands.S2C_ALLIANCE_LEAVE_MEMBER;
      }
   }
}

