package com.goodgamestudios.galaxy.controller.serverCommands.alliance
{
   import com.adobe.serialization.json.JSON;
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.ErrorCodes;
   import com.goodgamestudios.galaxy.controller.serverCommands.GalaxyCommand;
   import com.goodgamestudios.galaxy.view.dialogs.standard.GalaxyStandardOkDialog;
   import com.goodgamestudios.galaxy.view.dialogs.standard.properties.GalaxyStandardOkDialogProperties;
   
   public class AIMCommand extends GalaxyCommand
   {
      
      public function AIMCommand()
      {
         super();
      }
      
      override protected function get cmdId() : String
      {
         return Constants_SFCommands.S2C_ALLIANCE_INVITE_MEMBER;
      }
      
      override public function executeCommand(param1:int, param2:Array) : Boolean
      {
         switch(param1)
         {
            case ErrorCodes.ALL_OK:
               layoutManager.showDialog(GalaxyStandardOkDialog.NAME,new GalaxyStandardOkDialogProperties(Constants_XML_Ids.ALERT_TITLE_ALLIANCE_INVITATION_SENT,Constants_XML_Ids.ALERT_COPY_ALLIANCE_INVITATION_SENT,null,GenericTextIds.BUTTON_OKAY,[(com.adobe.serialization.json.JSON.decode(param2.shift()) as Object).IPN]));
               break;
            case ErrorCodes.DIFFERENT_FACTION:
               layoutManager.showDialog(GalaxyStandardOkDialog.NAME,new GalaxyStandardOkDialogProperties(GenericTextIds.ALERT_INFORMATION,Constants_XML_Ids.ALERT_COPY_ALLIANCE_INVITATION_FACTION,null,GenericTextIds.BUTTON_OKAY));
               break;
            default:
               showErrorDialog(param1,param2);
         }
         return false;
      }
   }
}

