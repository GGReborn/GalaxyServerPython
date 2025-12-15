package com.goodgamestudios.galaxy.controller.serverCommands.battle
{
   import com.adobe.serialization.json.JSON;
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.commanding.CommandController;
   import com.goodgamestudios.galaxy.constants.Constants_CliendCommands;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.ErrorCodes;
   import com.goodgamestudios.galaxy.constants.shared.SharedBalancing;
   import com.goodgamestudios.galaxy.controller.serverCommands.GalaxyCommand;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.outerspace.vo.sectorobject.StationOuterSpaceObjectVO;
   import com.goodgamestudios.galaxy.view.dialogs.battle.GalaxyRepairPortalAndAttackDialog;
   import com.goodgamestudios.galaxy.view.dialogs.building.properties.GalaxyBuildingRepairAllDialogProperties;
   import com.goodgamestudios.galaxy.view.dialogs.notenough.GalaxyNotEnoughPremiumDialog;
   import com.goodgamestudios.galaxy.view.dialogs.portalwarp.GalaxyPortalWarpRequestDialog;
   import com.goodgamestudios.galaxy.view.dialogs.standard.GalaxyStandardOkDialog;
   import com.goodgamestudios.galaxy.view.dialogs.standard.properties.GalaxyStandardOkDialogProperties;
   import com.goodgamestudios.galaxy.view.dialogs.standard.properties.GalaxyStandardYesNoDialogProperties;
   import com.goodgamestudios.stringhelper.TimeStringHelper;
   
   public class BSTCommand extends GalaxyCommand
   {
      
      public function BSTCommand()
      {
         super();
      }
      
      override protected function get cmdId() : String
      {
         return Constants_SFCommands.S2C_BATTLE_START;
      }
      
      override public function executeCommand(param1:int, param2:Array) : Boolean
      {
         var _loc3_:String = null;
         var _loc4_:Object = null;
         var _loc5_:int = 0;
         var _loc6_:GalaxyBuildingRepairAllDialogProperties = null;
         switch(param1)
         {
            case ErrorCodes.ALL_OK:
               layoutManager.hideAllDialogs();
               _loc4_ = com.adobe.serialization.json.JSON.decode(param2.shift());
               GalaxyModel.constructedUnitsData.parseSAU(_loc4_.sau);
               GalaxyModel.battleData.executeActionCommand(this.cmdId,_loc4_);
               break;
            case ErrorCodes.OWN_BASE_NOT_ATTACKABLE:
               layoutManager.hideAllDialogs();
               layoutManager.showDialog(GalaxyStandardOkDialog.NAME,new GalaxyStandardOkDialogProperties(GenericTextIds.ALERT_WARNING,"!OwnBaseNotAttackableCopy",this.joinOwnStation,GenericTextIds.BUTTON_CLOSE));
               break;
            case ErrorCodes.BASE_HAS_BATTLE_COOLDOWN:
               layoutManager.hideAllDialogs();
               _loc5_ = StationOuterSpaceObjectVO(GalaxyModel.stationData.stationInfo).remainingShieldTime;
               _loc3_ = TimeStringHelper.getShortTimeStringBySeconds(_loc5_,TimeStringHelper.HOURS_MINUTES_SECONDS_FORMAT);
               layoutManager.showDialog(GalaxyStandardOkDialog.NAME,new GalaxyStandardOkDialogProperties(GenericTextIds.ALERT_WARNING,Constants_XML_Ids.ALERT_COPY_SHIELD_REPAIR,null,GenericTextIds.BUTTON_CLOSE,[_loc3_]));
               break;
            case ErrorCodes.BASE_HAS_BATTLE_SHIELD:
               layoutManager.hideAllDialogs();
               _loc3_ = GalaxyModel.stationData.stationInfo.formattedShieldTime;
               layoutManager.showDialog(GalaxyStandardOkDialog.NAME,new GalaxyStandardOkDialogProperties(GenericTextIds.ALERT_WARNING,Constants_XML_Ids.SPY_COPY_WARNING_SHIELD,null,GenericTextIds.BUTTON_CLOSE,[_loc3_]));
               break;
            case ErrorCodes.BATTLE_ALREADY_RUNNING:
            case ErrorCodes.BATTLE_NOT_YOURS:
               layoutManager.hideAllDialogs();
               layoutManager.showDialog(GalaxyStandardOkDialog.NAME,new GalaxyStandardOkDialogProperties(GenericTextIds.ALERT_WARNING,Constants_XML_Ids.SPY_COPY_WARNING_CURRENTLY_ATTACKED,null,GenericTextIds.BUTTON_CLOSE));
               break;
            case ErrorCodes.DAMAGED_BUILDING_PORTAL:
               layoutManager.hideAllDialogs();
               _loc6_ = new GalaxyBuildingRepairAllDialogProperties();
               _loc6_.premiumCosts = SharedBalancing.BUILDING_REPAIR_ALL_PREMIUM;
               layoutManager.showDialog(GalaxyRepairPortalAndAttackDialog.NAME,_loc6_);
               break;
            case ErrorCodes.NO_LOADED_PORTALWARP:
               layoutManager.hideAllDialogs();
               layoutManager.showDialog(GalaxyPortalWarpRequestDialog.NAME,null);
               break;
            case ErrorCodes.NOT_ENOUGH_CURRENCY_PREMIUM:
               layoutManager.showDialog(GalaxyNotEnoughPremiumDialog.NAME,new GalaxyStandardYesNoDialogProperties(Constants_XML_Ids.WARNING_TITLE_NOT_ENOUGH_PREMIUM,Constants_XML_Ids.WARNING_COPY_NOT_ENOUGH_PREMIUM,controller.onClickMoreMoney,this.onAttackWithPremiumFail,this.onAttackWithPremiumFail,GenericTextIds.BUTTON_OKAY,GenericTextIds.BUTTON_NO));
               break;
            case ErrorCodes.LEVEL_TOO_LOW:
               layoutManager.hideAllDialogs();
               layoutManager.showDialog(GalaxyStandardOkDialog.NAME,new GalaxyStandardOkDialogProperties(GenericTextIds.ALERT_WARNING,Constants_XML_Ids.SPY_COPY_WARNING_LEVEL_HIGH,this.joinOwnStation,GenericTextIds.BUTTON_CLOSE));
               break;
            default:
               showErrorDialog(param1,param2);
         }
         GalaxyModel.battleData.onBattleAttackResponeSignal.signal();
         return false;
      }
      
      protected function joinOwnStation(param1:Object = null) : void
      {
         GalaxyModel.outerSpaceSectorData.joinMyMainStation();
      }
      
      private function onAttackWithPremiumFail(param1:Object = null) : void
      {
         GalaxyModel.outerSpaceSectorData.joinMyLastViewedStation();
      }
      
      override protected function onCloseErrorDialog(param1:Object = null) : void
      {
         CommandController.instance.executeCommand(Constants_CliendCommands.COMMAND_JOIN_STATION,[GalaxyModel.userData.stationList.lastViewedStationId]);
      }
   }
}

