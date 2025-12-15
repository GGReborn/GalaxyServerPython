package com.goodgamestudios.galaxy.controller.serverCommands.alliance
{
   import com.adobe.serialization.json.JSON;
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.ErrorCodes;
   import com.goodgamestudios.galaxy.controller.serverCommands.GalaxyCommand;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.dialogs.standard.GalaxyStandardOkDialog;
   import com.goodgamestudios.galaxy.view.dialogs.standard.properties.GalaxyStandardOkDialogProperties;
   
   public class ACNCommand extends GalaxyCommand
   {
      
      public function ACNCommand()
      {
         super();
      }
      
      override protected function get cmdId() : String
      {
         return Constants_SFCommands.S2C_ALLIANCE_CHANGE_NAME;
      }
      
      override public function executeCommand(param1:int, param2:Array) : Boolean
      {
         switch(param1)
         {
            case ErrorCodes.ALL_OK:
               GalaxyModel.ownAllianceData.parseACN(com.adobe.serialization.json.JSON.decode(param2.shift()));
               break;
            case ErrorCodes.NAME_ALREADY_IN_USE:
               layoutManager.showDialog(GalaxyStandardOkDialog.NAME,new GalaxyStandardOkDialogProperties(Constants_XML_Ids.ALERT_TITLE_ALLIANCE_NAME_OCCUPIED,Constants_XML_Ids.ALERT_COPY_ALLIANCE_NAME_OCCUPIED,null,GenericTextIds.BUTTON_OKAY));
               break;
            default:
               showErrorDialog(param1,param2);
         }
         return false;
      }
   }
}

