package com.goodgamestudios.galaxy.controller.serverCommands.message
{
   import com.goodgamestudios.commanding.CommandController;
   import com.goodgamestudios.galaxy.constants.Constants_CliendCommands;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.ErrorCodes;
   import com.goodgamestudios.galaxy.controller.serverCommands.GalaxyCommand;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.dialogs.standard.GalaxyStandardOkDialog;
   import com.goodgamestudios.galaxy.view.dialogs.standard.properties.GalaxyStandardOkDialogProperties;
   
   public class SMGCommand extends GalaxyCommand
   {
      
      public function SMGCommand()
      {
         super();
      }
      
      override protected function get cmdId() : String
      {
         return Constants_SFCommands.S2C_SEND_MESSAGE;
      }
      
      override public function executeCommand(param1:int, param2:Array) : Boolean
      {
         switch(param1)
         {
            case ErrorCodes.ALL_OK:
               GalaxyModel.messageData.messageSentSignal.signal();
               layoutManager.showDialog(GalaxyStandardOkDialog.NAME,new GalaxyStandardOkDialogProperties(Constants_XML_Ids.ALERT_TITLE_MAIL_SENT,Constants_XML_Ids.ALERT_COPY_MAIL_SENT));
               break;
            case ErrorCodes.USAGE_OF_BADWORDS:
               CommandController.instance.executeCommand(Constants_CliendCommands.COMMAND_BADWORD_EXECUTE,[param2]);
               break;
            case ErrorCodes.PLAYER_NOT_FOUND:
               layoutManager.showDialog(GalaxyStandardOkDialog.NAME,new GalaxyStandardOkDialogProperties(Constants_XML_Ids.ALERT_TITLE_MAIL_RECEIVER_NOT_FOUND,Constants_XML_Ids.ALERT_COPY_MAIL_RECEIVER_NOT_FOUND));
               break;
            case ErrorCodes.PLAYER_IGNORES_YOU:
               GalaxyModel.messageData.messageSentSignal.signal();
               break;
            case ErrorCodes.MESSAGE_CONTENT_TOO_LONG:
               layoutManager.showDialog(GalaxyStandardOkDialog.NAME,new GalaxyStandardOkDialogProperties(Constants_XML_Ids.ALERT_TITLE_MAIL_TOO_LONG,Constants_XML_Ids.ALERT_COPY_MAIL_TOO_LONG));
               break;
            default:
               showErrorDialog(param1,param2);
         }
         return false;
      }
   }
}

