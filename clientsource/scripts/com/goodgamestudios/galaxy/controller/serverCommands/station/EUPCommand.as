package com.goodgamestudios.galaxy.controller.serverCommands.station
{
   import com.adobe.serialization.json.JSON;
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.ErrorCodes;
   import com.goodgamestudios.galaxy.constants.shared.SharedBalancing;
   import com.goodgamestudios.galaxy.constants.shared.SharedConstants;
   import com.goodgamestudios.galaxy.controller.serverCommands.GalaxyCommand;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.dialogs.building.GalaxyBuildingRepairAllDialog;
   import com.goodgamestudios.galaxy.view.dialogs.building.properties.GalaxyBuildingRepairAllDialogProperties;
   import com.goodgamestudios.galaxy.view.dialogs.standard.GalaxyStandardOkDialog;
   import com.goodgamestudios.galaxy.view.dialogs.standard.properties.GalaxyStandardOkDialogProperties;
   
   public class EUPCommand extends GalaxyCommand
   {
      
      public function EUPCommand()
      {
         super();
      }
      
      public static function checkTutorial(param1:int) : void
      {
         GalaxyModel.tutorialData.waitForServerValidation = false;
         if(param1 == ErrorCodes.ALL_OK)
         {
            GalaxyModel.tutorialData.currentStep.processUserInteraction(checkTutorial);
         }
         else
         {
            GalaxyModel.tutorialData.currentStep.revertLastDoneSubStep();
         }
      }
      
      override protected function get cmdId() : String
      {
         return Constants_SFCommands.S2C_UPGRADE_OBJECT;
      }
      
      override public function executeCommand(param1:int, param2:Array) : Boolean
      {
         var _loc3_:Object = null;
         var _loc4_:GalaxyBuildingRepairAllDialogProperties = null;
         if(GalaxyModel.tutorialData.active)
         {
            checkTutorial(param1);
         }
         switch(param1)
         {
            case ErrorCodes.ALL_OK:
               _loc3_ = com.adobe.serialization.json.JSON.decode(param2.shift());
               GalaxyModel.stationData.updateObjectInfo([_loc3_.O]);
               GalaxyModel.stationData.updateStation();
               GalaxyModel.buildConstructionList.parse_SCL(_loc3_.scl);
               break;
            case ErrorCodes.NO_FREE_CONSTRUCTION_SLOT:
               layoutManager.showDialog(GalaxyStandardOkDialog.NAME,new GalaxyStandardOkDialogProperties(GenericTextIds.ALERT_INFORMATION,Constants_XML_Ids.ALERT_COPY_BUILDSLOTS_OCCUPIED,null,"",[SharedConstants.MAX_BUILDING_SLOTS]));
               break;
            case ErrorCodes.DAMAGED_BUILDING_HQ_OR_POPULATION:
               _loc4_ = new GalaxyBuildingRepairAllDialogProperties();
               _loc4_.premiumCosts = SharedBalancing.BUILDING_REPAIR_ALL_PREMIUM;
               _loc4_.isUpgradeRequest = true;
               layoutManager.showDialog(GalaxyBuildingRepairAllDialog.NAME,_loc4_);
               break;
            default:
               showErrorDialog(param1,param2);
         }
         return false;
      }
   }
}

