package com.goodgamestudios.galaxy.controller.serverCommands.globalinventory
{
   import com.adobe.serialization.json.JSON;
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   import com.goodgamestudios.galaxy.constants.Constants_Time;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.ErrorCodes;
   import com.goodgamestudios.galaxy.constants.shared.SharedBalancing;
   import com.goodgamestudios.galaxy.constants.shared.SharedConstants;
   import com.goodgamestudios.galaxy.controller.serverCommands.GalaxyCommand;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyBuySlotDialog;
   import com.goodgamestudios.galaxy.view.dialogs.building.GalaxyBuildingRepairAllDialog;
   import com.goodgamestudios.galaxy.view.dialogs.building.properties.GalaxyBuildingRepairAllDialogProperties;
   import com.goodgamestudios.galaxy.view.dialogs.properties.GalaxyBuySlotDialogProperties;
   import com.goodgamestudios.galaxy.view.dialogs.standard.GalaxyStandardOkDialog;
   import com.goodgamestudios.galaxy.view.dialogs.standard.properties.GalaxyStandardOkDialogProperties;
   
   public class GIPCommand extends GalaxyCommand
   {
      
      public function GIPCommand()
      {
         super();
      }
      
      override protected function get cmdId() : String
      {
         return Constants_SFCommands.S2C_GLOBAL_INVENTORY_PLACE_DECO;
      }
      
      override public function executeCommand(param1:int, param2:Array) : Boolean
      {
         var _loc3_:Object = null;
         var _loc4_:GalaxyBuildingRepairAllDialogProperties = null;
         var _loc5_:int = 0;
         switch(param1)
         {
            case ErrorCodes.ALL_OK:
               _loc3_ = com.adobe.serialization.json.JSON.decode(param2.shift());
               GalaxyModel.stationData.addNewObject(_loc3_);
               break;
            case ErrorCodes.INVALID_POSITION:
               break;
            case ErrorCodes.NO_FREE_CONSTRUCTION_SLOT:
               if(GalaxyModel.buildConstructionList.allSlotsBought())
               {
                  layoutManager.showDialog(GalaxyStandardOkDialog.NAME,new GalaxyStandardOkDialogProperties(GenericTextIds.ALERT_INFORMATION,Constants_XML_Ids.ALERT_COPY_BUILDSLOTS_OCCUPIED,null,"",[SharedConstants.MAX_BUILDING_SLOTS]));
                  break;
               }
               _loc5_ = SharedBalancing.CONSTRUCTION_SLOT_RENT_TIME * Constants_Time.SEC2DAYS;
               layoutManager.showDialog(GalaxyBuySlotDialog.NAME,new GalaxyBuySlotDialogProperties(GalaxyModel.costsData.getFinalCostsPremium(SharedBalancing.CONSTRUCTION_SLOT_RENT_PREMIUM),null,Constants_XML_Ids.REQUEST_TITLE_BUILDSLOT,Constants_XML_Ids.REQUEST_COPY_BUILDSLOT_ALERT,_loc5_.toString()));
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
         this.removeDragItem();
         return false;
      }
      
      private function removeDragItem() : void
      {
         layoutManager.isoScreen.isoWorld.mouse.unLockDragObject();
         layoutManager.isoScreen.isoWorld.mouse.removeIDragObject();
      }
   }
}

