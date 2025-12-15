package com.goodgamestudios.galaxy.controller.serverCommands.management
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
   
   public class CBNCommand extends GalaxyCommand
   {
      
      public function CBNCommand()
      {
         super();
      }
      
      override protected function get cmdId() : String
      {
         return Constants_SFCommands.S2C_CHANGE_BASE_NAME;
      }
      
      override public function executeCommand(param1:int, param2:Array) : Boolean
      {
         var _loc3_:Object = null;
         switch(param1)
         {
            case ErrorCodes.ALL_OK:
               _loc3_ = com.adobe.serialization.json.JSON.decode(param2.shift());
               GalaxyModel.userData.parseCBN(_loc3_);
               GalaxyModel.outerSpaceSectorData.resetAllSectorCacheTime();
               break;
            case ErrorCodes.BASE_NAME_ALREADY_IN_USE:
               layoutManager.showDialog(GalaxyStandardOkDialog.NAME,new GalaxyStandardOkDialogProperties(Constants_XML_Ids.ALERT_TITLE_TAKEN_BASENAME,Constants_XML_Ids.ALERT_COPY_TAKEN_BASENAME,null,GenericTextIds.BUTTON_CLOSE));
               break;
            case ErrorCodes.NAME_ALREADY_IN_USE:
               layoutManager.showDialog(GalaxyStandardOkDialog.NAME,new GalaxyStandardOkDialogProperties(Constants_XML_Ids.ALERT_TITLE_TAKEN_BASENAME,Constants_XML_Ids.ALERT_COPY_TAKEN_BASENAME_IS_USERNAME,null,GenericTextIds.BUTTON_CLOSE));
               break;
            default:
               showErrorDialog(param1,param2);
         }
         return false;
      }
   }
}

