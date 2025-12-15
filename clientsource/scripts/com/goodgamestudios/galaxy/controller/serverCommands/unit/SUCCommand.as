package com.goodgamestudios.galaxy.controller.serverCommands.unit
{
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.ErrorCodes;
   import com.goodgamestudios.galaxy.controller.serverCommands.GalaxyCommand;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.dialogs.standard.GalaxyStandardOkDialog;
   import com.goodgamestudios.galaxy.view.dialogs.standard.properties.GalaxyStandardOkDialogProperties;
   
   public class SUCCommand extends GalaxyCommand
   {
      
      public function SUCCommand()
      {
         super();
      }
      
      override protected function get cmdId() : String
      {
         return Constants_SFCommands.S2C_START_UNIT_CONSTRUCTION;
      }
      
      override public function executeCommand(param1:int, param2:Array) : Boolean
      {
         switch(param1)
         {
            case ErrorCodes.ALL_OK:
               break;
            case ErrorCodes.NO_FREE_CONSTRUCTION_SLOT:
               layoutManager.showDialog(GalaxyStandardOkDialog.NAME,new GalaxyStandardOkDialogProperties(Constants_XML_Ids.ALERT_TITLE_UNIT_CONSTRUCTIONSLOT,Constants_XML_Ids.ALERT_COPY_UNIT_CONSTRUCTIONSLOT));
               break;
            case ErrorCodes.NOT_ENOUGH_CURRENCY_PREMIUM:
               GalaxyModel.unitConstructionList.changeUnitConstructionListSignal.signal();
               showErrorDialog(param1,param2);
               break;
            default:
               showErrorDialog(param1,param2);
         }
         return false;
      }
   }
}

