package com.goodgamestudios.galaxy.controller.serverCommands.alliance
{
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.ErrorCodes;
   import com.goodgamestudios.galaxy.controller.serverCommands.GalaxyCommand;
   import com.goodgamestudios.galaxy.view.dialogs.standard.GalaxyStandardOkDialog;
   import com.goodgamestudios.galaxy.view.dialogs.standard.properties.GalaxyStandardOkDialogProperties;
   
   public class APSCommand extends GalaxyCommand
   {
      
      public function APSCommand()
      {
         super();
      }
      
      override protected function get cmdId() : String
      {
         return Constants_SFCommands.S2C_ALLIANCE_MEMBERSHIP_REQUEST_SENT;
      }
      
      override public function executeCommand(param1:int, param2:Array) : Boolean
      {
         switch(param1)
         {
            case ErrorCodes.ALL_OK:
               layoutManager.showDialog(GalaxyStandardOkDialog.NAME,new GalaxyStandardOkDialogProperties(Constants_XML_Ids.ALERT_ALLIANCEAPPLICATION_TITLE_APPLICATION_SENT,Constants_XML_Ids.ALERT_ALLIANCEAPPLICATION_COPY_APPLICATION_SENT));
               break;
            default:
               showErrorDialog(param1,param2);
         }
         return false;
      }
   }
}

