package com.goodgamestudios.galaxy.controller.serverCommands.module
{
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   import com.goodgamestudios.galaxy.constants.shared.ErrorCodes;
   import com.goodgamestudios.galaxy.controller.serverCommands.GalaxyCommand;
   import com.goodgamestudios.galaxy.view.dialogs.module.GalaxyModuleActivateDialog;
   
   public class BMOCommand extends GalaxyCommand
   {
      
      public function BMOCommand()
      {
         super();
      }
      
      override protected function get cmdId() : String
      {
         return Constants_SFCommands.S2C_BUY_MODULE;
      }
      
      override public function executeCommand(param1:int, param2:Array) : Boolean
      {
         switch(param1)
         {
            case ErrorCodes.ALL_OK:
               layoutManager.hideDialog(GalaxyModuleActivateDialog);
               break;
            case ErrorCodes.ALREADY_OWNED_ITEM:
               layoutManager.hideDialog(GalaxyModuleActivateDialog);
               break;
            default:
               layoutManager.hideDialog(GalaxyModuleActivateDialog);
               showErrorDialog(param1,param2);
         }
         return false;
      }
   }
}

