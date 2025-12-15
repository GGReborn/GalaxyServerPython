package com.goodgamestudios.galaxy.controller.clientCommands.data
{
   import com.goodgamestudios.basic.controller.BasicSmartfoxConstants;
   import com.goodgamestudios.basic.event.SmartfoxEvent;
   import com.goodgamestudios.basic.model.BasicModel;
   import com.goodgamestudios.commanding.SimpleCommand;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   import com.goodgamestudios.galaxy.controller.commandVO.ammo.C2SAmmoShowVO;
   import com.goodgamestudios.galaxy.controller.commandVO.booster.C2SShowPlayerBoosterVO;
   import com.goodgamestudios.galaxy.controller.commandVO.configurablefeature.C2SGetConfigFeaturesVO;
   import com.goodgamestudios.galaxy.controller.commandVO.dailycheckin.C2SCheckinShow;
   import com.goodgamestudios.galaxy.controller.commandVO.globalinventory.C2SGlobalInventoryGet;
   import com.goodgamestudios.galaxy.controller.commandVO.honor.C2SHonorPastCyclesVO;
   import com.goodgamestudios.galaxy.controller.commandVO.ingameevents.C2SIngameEventProgressVO;
   import com.goodgamestudios.galaxy.controller.commandVO.messages.C2SShowMessagesVO;
   import com.goodgamestudios.galaxy.controller.commandVO.module.C2SShowBoughtModulesVO;
   import com.goodgamestudios.galaxy.controller.commandVO.quest.C2SShowStartupQuestsVO;
   import com.goodgamestudios.galaxy.controller.commandVO.research.C2SShowResearchProgressVO;
   import com.goodgamestudios.galaxy.controller.commandVO.research.C2SShowResearchedUnitsVO;
   import com.goodgamestudios.galaxy.controller.commandVO.session.C2SOnlineTimeRewardDataVO;
   import com.goodgamestudios.galaxy.controller.commandVO.spaceport.C2SListSpaceportsVO;
   import com.goodgamestudios.galaxy.controller.commandVO.station.C2SGetStationProductionDataVO;
   import com.goodgamestudios.galaxy.controller.commandVO.station.C2SGetStationResourceVO;
   import com.goodgamestudios.galaxy.controller.commandVO.unit.C2SShowAllUnitsVO;
   import com.goodgamestudios.galaxy.controller.commandVO.userdata.C2SGetSecondsTillMidnightVO;
   import com.goodgamestudios.galaxy.controller.commandVO.warp.C2SPortalWarpDataVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   
   public class GalaxyRequestStationDataCommand extends SimpleCommand
   {
      
      public function GalaxyRequestStationDataCommand()
      {
         super();
      }
      
      override public function execute(param1:Object = null) : void
      {
         var _loc2_:int = GalaxyModel.stationData.stationID;
         GalaxyModel.smartfoxClient.sendMessage(BasicSmartfoxConstants.C2S_NEW_CASH_HASH,[]);
         BasicModel.smartfoxClient.addEventListener(SmartfoxEvent.EXTENSION_RESPONSE,this.onExtensionResponse);
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SShowStartupQuestsVO());
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SShowResearchedUnitsVO());
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SShowResearchProgressVO());
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SShowBoughtModulesVO());
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SShowPlayerBoosterVO());
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SAmmoShowVO());
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SGetStationResourceVO({"SID":_loc2_}));
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SGetStationProductionDataVO(_loc2_));
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SShowAllUnitsVO(_loc2_));
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SPortalWarpDataVO(_loc2_));
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SListSpaceportsVO(_loc2_));
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SGlobalInventoryGet());
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SShowMessagesVO());
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SGetSecondsTillMidnightVO());
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SHonorPastCyclesVO());
      }
      
      private function onExtensionResponse(param1:SmartfoxEvent) : void
      {
         if(param1.cmdId == Constants_SFCommands.S2C_SHOW_STARTUP_QUESTS)
         {
            BasicModel.smartfoxClient.removeEventListener(SmartfoxEvent.EXTENSION_RESPONSE,this.onExtensionResponse);
            GalaxyModel.smartfoxClient.sendCommandVO(new C2SIngameEventProgressVO());
            GalaxyModel.smartfoxClient.sendCommandVO(new C2SOnlineTimeRewardDataVO());
            GalaxyModel.smartfoxClient.sendCommandVO(new C2SGetConfigFeaturesVO());
            GalaxyModel.smartfoxClient.sendCommandVO(new C2SCheckinShow());
         }
      }
   }
}

