package com.goodgamestudios.galaxy.controller.serverCommands.outerspace
{
   import com.adobe.serialization.json.JSON;
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.commanding.CommandController;
   import com.goodgamestudios.galaxy.constants.Constants_CliendCommands;
   import com.goodgamestudios.galaxy.constants.Constants_LayoutStates;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.BaseType;
   import com.goodgamestudios.galaxy.constants.shared.ErrorCodes;
   import com.goodgamestudios.galaxy.controller.serverCommands.GalaxyCommand;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.GalaxyDialogHandler;
   import com.goodgamestudios.galaxy.view.dialogs.standard.GalaxyStandardOkDialog;
   import com.goodgamestudios.galaxy.view.dialogs.standard.properties.GalaxyStandardOkDialogProperties;
   
   public class JAACommand extends GalaxyCommand
   {
      
      public function JAACommand()
      {
         super();
      }
      
      public static function tutorialCheck() : void
      {
         GalaxyModel.tutorialData.currentStep.processUserInteraction(tutorialCheck);
      }
      
      override protected function get cmdId() : String
      {
         return Constants_SFCommands.S2C_JOIN_STATION;
      }
      
      override public function executeCommand(param1:int, param2:Array) : Boolean
      {
         var _loc3_:Object = null;
         var _loc4_:int = 0;
         var _loc5_:Object = null;
         var _loc6_:* = false;
         switch(param1)
         {
            case ErrorCodes.ALL_OK:
               layoutManager.hideAllScreens();
               layoutManager.hideAllDialogs();
               layoutManager.hideAllPanels();
               layoutManager.showBackgroundLayer();
               GalaxyModel.stationData.destroy();
               GalaxyModel.battleData.dispose();
               _loc3_ = com.adobe.serialization.json.JSON.decode(param2.shift());
               _loc4_ = int(_loc3_.T);
               GalaxyModel.stationData.parse_GST(_loc3_.gst,_loc4_);
               GalaxyModel.stationData.stationResource.parseResources(_loc3_.grc);
               _loc5_ = _loc3_.gst.BI;
               _loc6_ = _loc5_ != null;
               this.joinStation(_loc4_,_loc6_);
               if(_loc6_)
               {
                  this.initBattle(_loc5_);
                  break;
               }
               GalaxyModel.battleData.resetBattleState();
               break;
            case ErrorCodes.BASE_NOT_FOUND:
               layoutManager.showDialog(GalaxyStandardOkDialog.NAME,new GalaxyStandardOkDialogProperties(GenericTextIds.ALERT_INFORMATION,Constants_XML_Ids.ALERT_COPY_BASE_DELETED));
               break;
            default:
               showErrorDialog(param1,param2);
         }
         return false;
      }
      
      private function initBattle(param1:Object) : void
      {
         if(param1)
         {
            GalaxyModel.stationData.updateHealthOfBuildings(param1.BHP);
         }
         GalaxyModel.battleData.parseBattleInfo(param1,true);
      }
      
      private function joinStation(param1:int, param2:Boolean = false) : void
      {
         var _loc3_:Boolean = false;
         GalaxyModel.stationData.increaseStationJoined();
         switch(param1)
         {
            case BaseType.PVP:
               _loc3_ = layoutManager.inGameState;
               if(GalaxyModel.stationData.isUserStation)
               {
                  layoutManager.state = param2 ? Constants_LayoutStates.STATE_USER_STATION_IN_ATTACK : Constants_LayoutStates.STATE_USER_STATION;
                  GalaxyModel.battleData.stationIsNotUnderAttackSignal.removeAll();
                  if(_loc3_ && GalaxyModel.tutorialData.active)
                  {
                     tutorialCheck();
                  }
                  this.requestStationData();
                  GalaxyDialogHandler.getInstance().blockDialogs = false;
                  break;
               }
               layoutManager.state = Constants_LayoutStates.STATE_OTHER_STATION;
               break;
            case BaseType.PVE:
               layoutManager.state = Constants_LayoutStates.STATE_PVE_STATION;
         }
      }
      
      private function requestStationData() : void
      {
         CommandController.instance.executeCommand(Constants_CliendCommands.COMMAND_GALAXY_REQUEST_STATION_DATA);
      }
   }
}

