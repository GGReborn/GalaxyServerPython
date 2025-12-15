package com.goodgamestudios.galaxy.controller.serverCommands.alliance
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.ErrorCodes;
   import com.goodgamestudios.galaxy.controller.serverCommands.GalaxyCommand;
   import com.goodgamestudios.galaxy.view.dialogs.standard.GalaxyStandardOkDialog;
   import com.goodgamestudios.galaxy.view.dialogs.standard.properties.GalaxyStandardOkDialogProperties;
   
   public class APACommand extends GalaxyCommand
   {
      
      public function APACommand()
      {
         super();
      }
      
      override protected function get cmdId() : String
      {
         return Constants_SFCommands.S2C_ALLIANCE_MEMBERSHIP_REQUEST_ACCEPTED;
      }
      
      override public function executeCommand(param1:int, param2:Array) : Boolean
      {
         switch(param1)
         {
            case ErrorCodes.ALL_OK:
               break;
            case ErrorCodes.ALLIANCE_MEMBER_LIMIT_REACHED:
               layoutManager.showDialog(GalaxyStandardOkDialog.NAME,new GalaxyStandardOkDialogProperties(GenericTextIds.ALERT_WARNING,Constants_XML_Ids.ALERT_COPY_ALLIANCE_INVITATION_MAIL_ALLIANCE_FULL,null,GenericTextIds.BUTTON_CLOSE));
               break;
            case ErrorCodes.ALLREADY_IN_ALLIANCE:
               layoutManager.showDialog(GalaxyStandardOkDialog.NAME,new GalaxyStandardOkDialogProperties(GenericTextIds.ALERT_WARNING,Constants_XML_Ids.ALERT_COPY_ALLIANCE_INVITATION_MAIL_ALREADY_MEMBER,null,GenericTextIds.BUTTON_CLOSE));
               break;
            default:
               showErrorDialog(param1,param2);
         }
         return false;
      }
   }
}

