package com.goodgamestudios.galaxy.controller.serverCommands.account
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   import com.goodgamestudios.galaxy.constants.shared.ErrorCodes;
   import com.goodgamestudios.galaxy.controller.serverCommands.GalaxyCommand;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.dialogs.standard.GalaxyStandardOkDialog;
   import com.goodgamestudios.galaxy.view.dialogs.standard.properties.GalaxyStandardOkDialogProperties;
   
   public class LCPCommand extends GalaxyCommand
   {
      
      public function LCPCommand()
      {
         super();
      }
      
      override protected function get cmdId() : String
      {
         return Constants_SFCommands.S2C_CHANGE_PASSWORD;
      }
      
      override public function executeCommand(param1:int, param2:Array) : Boolean
      {
         switch(param1)
         {
            case ErrorCodes.ALL_OK:
               if(GalaxyModel.localData.readLoginDataUsername() != null && GalaxyModel.localData.readLoginDataUsername() != "" && GalaxyModel.localData.readLoginDataPass() != null && GalaxyModel.localData.readLoginDataPass() != "")
               {
               }
               GalaxyModel.localData.updateChangedCreds();
               layoutManager.hideAllDialogs();
               layoutManager.showDialog(GalaxyStandardOkDialog.NAME,new GalaxyStandardOkDialogProperties(GenericTextIds.PASSWORD_CHANGE_TITLE,GenericTextIds.PASSWORD_CHANGE_SUCCESS,null,GenericTextIds.BUTTON_OKAY));
               return true;
            case ErrorCodes.INVALID_PASSWORD:
               layoutManager.showDialog(GalaxyStandardOkDialog.NAME,new GalaxyStandardOkDialogProperties(GenericTextIds.ALERT_WATCHOUT,GenericTextIds.PASSWORD_CHANGE_FAILED,null,GenericTextIds.BUTTON_OKAY));
               break;
            default:
               layoutManager.showDialog(GalaxyStandardOkDialog.NAME,new GalaxyStandardOkDialogProperties(GenericTextIds.ALERT_WATCHOUT,GenericTextIds.PASSWORD_CHANGE_FAILED_SPECIALCHARACTERS,null,GenericTextIds.BUTTON_OKAY));
         }
         return false;
      }
   }
}

