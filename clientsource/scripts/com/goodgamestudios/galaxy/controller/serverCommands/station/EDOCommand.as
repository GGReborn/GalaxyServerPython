package com.goodgamestudios.galaxy.controller.serverCommands.station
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
   
   public class EDOCommand extends GalaxyCommand
   {
      
      public function EDOCommand()
      {
         super();
      }
      
      override protected function get cmdId() : String
      {
         return Constants_SFCommands.S2C_DISASSEMBLE_OBJECT;
      }
      
      override public function executeCommand(param1:int, param2:Array) : Boolean
      {
         var _loc3_:Object = null;
         switch(param1)
         {
            case ErrorCodes.ALL_OK:
               _loc3_ = com.adobe.serialization.json.JSON.decode(param2.shift());
               GalaxyModel.stationData.updateObjectInfo([_loc3_.O]);
               GalaxyModel.stationData.updateStation();
               break;
            case ErrorCodes.NOT_ENOUGH_FREE_POPULATION:
               layoutManager.showDialog(GalaxyStandardOkDialog.NAME,new GalaxyStandardOkDialogProperties(Constants_XML_Ids.ALERT_TITLE_BUILDING_DISSASEMBLY_LOW_POPULATION,Constants_XML_Ids.ALERT_COPY_BUILDING_DISSASEMBLY_LOW_POPULATION,null,GenericTextIds.BUTTON_OKAY));
               break;
            default:
               showErrorDialog(param1,param2);
         }
         return false;
      }
   }
}

