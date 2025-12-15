package com.goodgamestudios.galaxy
{
   import com.goodgamestudios.basic.BasicGame;
   import com.goodgamestudios.basic.EnvGlobalsHandler;
   import com.goodgamestudios.basic.IEnvironmentGlobals;
   import com.goodgamestudios.basic.constants.BasicConstants;
   import com.goodgamestudios.basic.controller.BasicController;
   import com.goodgamestudios.basic.controller.clientCommands.BasicAddExtraCurrencyCommand;
   import com.goodgamestudios.basic.controller.clientCommands.BasicChangeCountryCommand;
   import com.goodgamestudios.basic.controller.clientCommands.BasicCheckMaintenanceCommand;
   import com.goodgamestudios.basic.controller.clientCommands.BasicConnectClientCommand;
   import com.goodgamestudios.basic.controller.clientCommands.BasicConnectToInstanceVOCommand;
   import com.goodgamestudios.basic.controller.clientCommands.BasicDestroyGameCommand;
   import com.goodgamestudios.basic.controller.clientCommands.BasicInviteFriendJsonCommand;
   import com.goodgamestudios.basic.controller.clientCommands.BasicLoginJsonCommand;
   import com.goodgamestudios.basic.controller.clientCommands.BasicOnClickMoreCurrencyCommand;
   import com.goodgamestudios.basic.controller.clientCommands.BasicOpenForumCommand;
   import com.goodgamestudios.basic.controller.clientCommands.BasicPrepareReconnectCommand;
   import com.goodgamestudios.basic.controller.clientCommands.BasicRegisterJsonCommand;
   import com.goodgamestudios.basic.controller.clientCommands.BasicShowComaTeaserCommand;
   import com.goodgamestudios.basic.controller.clientCommands.BasicShowRegisterDialogCommand;
   import com.goodgamestudios.basic.event.SmartfoxEvent;
   import com.goodgamestudios.basic.model.BasicModel;
   import com.goodgamestudios.basic.view.BasicBackgroundComponent;
   import com.goodgamestudios.basic.view.BasicLanguageFontManager;
   import com.goodgamestudios.basic.view.BasicLayoutManager;
   import com.goodgamestudios.commanding.CommandController;
   import com.goodgamestudios.galaxy.constants.Constants_CliendCommands;
   import com.goodgamestudios.galaxy.constants.Constants_LayoutStates;
   import com.goodgamestudios.galaxy.controller.clientCommands.GalaxyBadwordResponseCommand;
   import com.goodgamestudios.galaxy.controller.clientCommands.GalaxyExecuteCheatCommand;
   import com.goodgamestudios.galaxy.controller.clientCommands.GalaxyJoinStationAndShowPanel;
   import com.goodgamestudios.galaxy.controller.clientCommands.GalaxyJoinStationCommand;
   import com.goodgamestudios.galaxy.controller.clientCommands.alliance.GalaxyOnLeaveAllianceCommand;
   import com.goodgamestudios.galaxy.controller.clientCommands.basic.GalaxyLostPasswordCommand;
   import com.goodgamestudios.galaxy.controller.clientCommands.basic.GalaxyVerifyPlayerMailCommand;
   import com.goodgamestudios.galaxy.controller.clientCommands.battlereport.GalaxyShowBattleReportCommand;
   import com.goodgamestudios.galaxy.controller.clientCommands.connection.GalaxyConnectionFailedCommand;
   import com.goodgamestudios.galaxy.controller.clientCommands.connection.GalaxyConnectionLostCommand;
   import com.goodgamestudios.galaxy.controller.clientCommands.connection.GalaxyConnectionTimeoutCommand;
   import com.goodgamestudios.galaxy.controller.clientCommands.connection.GalaxyExtensionResponseCommand;
   import com.goodgamestudios.galaxy.controller.clientCommands.connection.GalaxyJoinedRoomCommand;
   import com.goodgamestudios.galaxy.controller.clientCommands.connection.GalaxyLoginCommand;
   import com.goodgamestudios.galaxy.controller.clientCommands.connection.GalaxyLogoutCommand;
   import com.goodgamestudios.galaxy.controller.clientCommands.connection.GalaxyReconnectCommand;
   import com.goodgamestudios.galaxy.controller.clientCommands.connection.GalaxyRegisterUserCommand;
   import com.goodgamestudios.galaxy.controller.clientCommands.data.GalaxyRequestStartupDataCommand;
   import com.goodgamestudios.galaxy.controller.clientCommands.data.GalaxyRequestStationDataCommand;
   import com.goodgamestudios.galaxy.controller.clientCommands.honor.GalaxyHonorNextTeaserShowCommand;
   import com.goodgamestudios.galaxy.controller.clientCommands.inits.GalaxyInitServerCommandsCommand;
   import com.goodgamestudios.galaxy.controller.clientCommands.inits.GalaxyInitalizeControllerCommand;
   import com.goodgamestudios.galaxy.controller.clientCommands.layout.GalaxyExecuteLayoutStateCommand;
   import com.goodgamestudios.galaxy.controller.clientCommands.layout.GalaxyInitLayoutStatesCommand;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.GalaxyCostsData;
   import com.goodgamestudios.galaxy.model.components.GalaxyDialogHandler;
   import com.goodgamestudios.galaxy.model.components.GalaxyMovingData;
   import com.goodgamestudios.galaxy.model.components.GalaxyUserData;
   import com.goodgamestudios.galaxy.model.components.alliance.basicdata.GalaxyAllianceChatModel;
   import com.goodgamestudios.galaxy.model.components.alliance.basicdata.GalaxyAllianceExternalData;
   import com.goodgamestudios.galaxy.model.components.alliance.basicdata.GalaxyAllianceOwnData;
   import com.goodgamestudios.galaxy.model.components.ammo.AmmoData;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyExpansionData;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyGFXData;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyLimitWodData;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxySharedObject;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxySmartfoxClient;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxySocialData;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyWodData;
   import com.goodgamestudios.galaxy.model.components.battle.GalaxyBattleData;
   import com.goodgamestudios.galaxy.model.components.booster.GalaxyBoosterData;
   import com.goodgamestudios.galaxy.model.components.build.GalaxyDecoShopData;
   import com.goodgamestudios.galaxy.model.components.configurablefeature.GalaxyConfigurableFeatureData;
   import com.goodgamestudios.galaxy.model.components.construction.BuildConstructionList;
   import com.goodgamestudios.galaxy.model.components.dailycheckin.GalaxyDailyCheckinData;
   import com.goodgamestudios.galaxy.model.components.distanceweapon.GalaxyDistanceWeaponData;
   import com.goodgamestudios.galaxy.model.components.globalinventory.GalaxyInventoryData;
   import com.goodgamestudios.galaxy.model.components.honor.GalaxyChallengeCupDecoData;
   import com.goodgamestudios.galaxy.model.components.honor.finisher.GalaxyHonorFinisherData;
   import com.goodgamestudios.galaxy.model.components.honor.teaser.GalaxyHonorTeaserData;
   import com.goodgamestudios.galaxy.model.components.honor.time.GalaxyHonorCycleTimeData;
   import com.goodgamestudios.galaxy.model.components.ingameevents.GalaxyEventMovingData;
   import com.goodgamestudios.galaxy.model.components.ingameevents.GalaxyIngameEventData;
   import com.goodgamestudios.galaxy.model.components.message.GalaxyMessageData;
   import com.goodgamestudios.galaxy.model.components.module.GalaxyModuleData;
   import com.goodgamestudios.galaxy.model.components.outerspace.GalaxyOuterSpaceSectorData;
   import com.goodgamestudios.galaxy.model.components.outerspace.GalaxyOuterSpaceSectorStationListData;
   import com.goodgamestudios.galaxy.model.components.owner.GalaxyOwnerData;
   import com.goodgamestudios.galaxy.model.components.portalwarp.GalaxyPortalWarpData;
   import com.goodgamestudios.galaxy.model.components.premiumshop.GalaxyPremiumShopData;
   import com.goodgamestudios.galaxy.model.components.quest.GalaxyQuestData;
   import com.goodgamestudios.galaxy.model.components.ranking.GalaxyRankingModel;
   import com.goodgamestudios.galaxy.model.components.ranking.honor.HonorAllianceRankingData;
   import com.goodgamestudios.galaxy.model.components.ranking.honor.HonorPlayerRankingData;
   import com.goodgamestudios.galaxy.model.components.ranking.honor.leaderboard.HonorLeaderboardData;
   import com.goodgamestudios.galaxy.model.components.research.GalaxyReserachData;
   import com.goodgamestudios.galaxy.model.components.session.GalaxySessionData;
   import com.goodgamestudios.galaxy.model.components.spaceport.GalaxySpacePortData;
   import com.goodgamestudios.galaxy.model.components.station.GalaxyStationData;
   import com.goodgamestudios.galaxy.model.components.tutorial.GalaxyTutorialModel;
   import com.goodgamestudios.galaxy.model.components.unit.GalaxyConstructedUnitsData;
   import com.goodgamestudios.galaxy.model.components.unit.GalaxyUnitShopData;
   import com.goodgamestudios.galaxy.model.components.unit.UnitConstructionList;
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   import com.goodgamestudios.observer.IObserver;
   import com.goodgamestudios.observer.ObserverManager;
   import com.goodgamestudios.rendering.GoodgameBitmapEngine;
   import com.goodgamestudios.utils.ZipUtil;
   import flash.events.Event;
   import flash.utils.ByteArray;
   import flash.utils.getTimer;
   
   public class GalaxyGame extends BasicGame
   {
      
      private var _configXML:XML;
      
      private var modelObserverManager:IObserver;
      
      private var _updateModel:Boolean = false;
      
      public function GalaxyGame(param1:BasicBackgroundComponent)
      {
         super(param1);
         this.modelObserverManager = new ObserverManager();
         GoodgameBitmapEngine.instance.smoothing = true;
      }
      
      override protected function registerCommands() : void
      {
         BasicController.init(GalaxyEnvironmentGlobals);
         CommandController.instance.registerCommand(BasicController.COMMAND_LOGOUT,GalaxyLogoutCommand);
         CommandController.instance.registerCommand(BasicController.COMMAND_RECONNECT,GalaxyReconnectCommand);
         CommandController.instance.registerCommand(BasicController.COMMAND_OPEN_FORUM,BasicOpenForumCommand);
         CommandController.instance.registerCommand(BasicController.COMMAND_DESTROY_GAME,BasicDestroyGameCommand);
         CommandController.instance.registerCommand(BasicController.COMMAND_SHOW_REGISTER_DIALOG,BasicShowRegisterDialogCommand);
         CommandController.instance.registerCommand(BasicController.COMMAND_SHOW_COMA_TEASER,BasicShowComaTeaserCommand);
         CommandController.instance.registerCommand(BasicController.COMMAND_JOINED_ROOM,GalaxyJoinedRoomCommand);
         CommandController.instance.registerCommand(BasicController.COMMAND_CONNECTION_FAILED,GalaxyConnectionFailedCommand);
         CommandController.instance.registerCommand(BasicController.COMMAND_CONNECTION_TIMEOUT,GalaxyConnectionTimeoutCommand);
         CommandController.instance.registerCommand(BasicController.COMMAND_PREPARE_RECONNECT,BasicPrepareReconnectCommand);
         CommandController.instance.registerCommand(BasicController.COMMAND_ADD_EXTRA_CURRENCY,BasicAddExtraCurrencyCommand);
         CommandController.instance.registerCommand(BasicController.COMMAND_ON_CLICK_MORE_CURRENY,BasicOnClickMoreCurrencyCommand);
         CommandController.instance.registerCommand(BasicController.COMMAND_LOGIN_JSON,BasicLoginJsonCommand);
         CommandController.instance.registerCommand(BasicController.COMMAND_REGISTER_USER_JSON,BasicRegisterJsonCommand);
         CommandController.instance.registerCommand(BasicController.COMMAND_INVITE_FRIEND_JSON,BasicInviteFriendJsonCommand);
         CommandController.instance.registerCommand(Constants_CliendCommands.COMMAND_EXECUTE_CHEATS,GalaxyExecuteCheatCommand);
         CommandController.instance.registerCommand(Constants_CliendCommands.COMMAND_BADWORD_EXECUTE,GalaxyBadwordResponseCommand);
         CommandController.instance.registerCommand(Constants_CliendCommands.COMMAND_INIT_LAYOUT_STATES,GalaxyInitLayoutStatesCommand);
         CommandController.instance.registerCommand(Constants_CliendCommands.COMMAND_EXECUTE_LAYOUT_STATES,GalaxyExecuteLayoutStateCommand);
         CommandController.instance.registerCommand(BasicController.COMMAND_REGISTER_USER,GalaxyRegisterUserCommand);
         CommandController.instance.registerCommand(BasicController.COMMAND_LOGIN,GalaxyLoginCommand);
         CommandController.instance.registerCommand(BasicController.COMMAND_EXTENSION_RESPONSE,GalaxyExtensionResponseCommand);
         CommandController.instance.registerCommand(BasicController.COMMAND_CONNECTION_LOST,GalaxyConnectionLostCommand);
         CommandController.instance.registerCommand(BasicController.COMMAND_INIT_SERVERCOMMANDS,GalaxyInitServerCommandsCommand);
         CommandController.instance.registerCommand(BasicController.COMMAND_INITALIZE_CONTROLLER,GalaxyInitalizeControllerCommand);
         CommandController.instance.registerCommand(Constants_CliendCommands.COMMAND_GALAXY_REQUEST_STARTUP_DATA,GalaxyRequestStartupDataCommand);
         CommandController.instance.registerCommand(Constants_CliendCommands.COMMAND_GALAXY_REQUEST_STATION_DATA,GalaxyRequestStationDataCommand);
         CommandController.instance.registerCommand(Constants_CliendCommands.COMMAND_HONOR_NEXT_TEASER_SHOW,GalaxyHonorNextTeaserShowCommand);
         CommandController.instance.registerCommand(Constants_CliendCommands.COMMAND_SHOW_BATTLE_REPORT,GalaxyShowBattleReportCommand);
         CommandController.instance.registerCommand(Constants_CliendCommands.COMMAND_JOIN_STATION,GalaxyJoinStationCommand);
         CommandController.instance.registerCommand(Constants_CliendCommands.COMMAND_JOIN_OWN_STATION_AND_SHOW_PANEL,GalaxyJoinStationAndShowPanel);
         CommandController.instance.registerCommand(BasicController.COMMAND_CHANGE_COUNTRY,BasicChangeCountryCommand);
         CommandController.instance.registerCommand(BasicController.COMMAND_CHECK_MAINTENANCE,BasicCheckMaintenanceCommand);
         CommandController.instance.registerCommand(BasicController.COMMAND_CONNECT_TO_INSTANCEVO,BasicConnectToInstanceVOCommand);
         CommandController.instance.registerCommand(BasicController.COMMAND_CONNECT_CLIENT,BasicConnectClientCommand);
         CommandController.instance.registerCommand(Constants_CliendCommands.COMMAND_ON_LEAVE_ALLIANCE,GalaxyOnLeaveAllianceCommand);
         CommandController.instance.registerCommand(BasicController.COMMAND_LOST_PASSWORD,GalaxyLostPasswordCommand);
         CommandController.instance.registerCommand(BasicController.COMMAND_VERIFY_PLAYER_MAIL,GalaxyVerifyPlayerMailCommand);
      }
      
      override protected function initializeGame() : void
      {
         this.initModel();
         this.initView();
         this.initController();
         GalaxyModel.smartfoxClient.addEventListener(SmartfoxEvent.CONNECTION_LOST,this.onConnectionLost,false,-1);
      }
      
      private function onConnectionLost(param1:SmartfoxEvent) : void
      {
         switch(this.layoutManager.currentState)
         {
            case BasicLayoutManager.STATE_LOGIN:
               break;
            default:
               this.reInitializGame();
         }
      }
      
      private function initModel() : void
      {
         var _loc1_:Object = BasicModel.basicLoaderData.appLoader.getLoaderData(BasicConstants.ITEM_XML_LOADER);
         this._configXML = XML(ZipUtil.unzip(_loc1_ as ByteArray));
         GalaxyModel.smartfoxClient = new GalaxySmartfoxClient();
         GalaxyModel.worldObjectData = new GalaxyWodData(this._configXML);
         GalaxyModel.limitWodData = new GalaxyLimitWodData(this._configXML);
         GalaxyModel.expansionData = new GalaxyExpansionData();
         GalaxyModel.localData = new GalaxySharedObject();
         GalaxyModel.socialData = new GalaxySocialData();
         GalaxyModel.sessionData = new GalaxySessionData();
         GalaxyModel.gfxData = new GalaxyGFXData();
         GalaxyModel.costsData = new GalaxyCostsData();
         GalaxyModel.researchData = new GalaxyReserachData();
         GalaxyModel.moduleData = new GalaxyModuleData();
         GalaxyModel.constructedUnitsData = new GalaxyConstructedUnitsData();
         GalaxyModel.messageData = new GalaxyMessageData();
         GalaxyModel.globalInventory = new GalaxyInventoryData();
         GalaxyModel.dailyCheckin = new GalaxyDailyCheckinData();
         GalaxyModel.unitConstructionList = new UnitConstructionList();
         GalaxyModel.buildConstructionList = new BuildConstructionList();
         GalaxyModel.premiumShopData = new GalaxyPremiumShopData();
         GalaxyModel.decoShopData = new GalaxyDecoShopData();
         GalaxyModel.challengeCupDecoData = new GalaxyChallengeCupDecoData();
         GalaxyModel.unitShopData = new GalaxyUnitShopData();
         GalaxyModel.distanceWeaponData = new GalaxyDistanceWeaponData();
         GalaxyModel.playerBooster = new GalaxyBoosterData();
         GalaxyModel.ingameEventData = new GalaxyIngameEventData();
         GalaxyModel.ownAllianceData = new GalaxyAllianceOwnData();
         GalaxyModel.externalAllianceData = new GalaxyAllianceExternalData();
         GalaxyModel.chatData = new GalaxyAllianceChatModel();
         GalaxyModel.rankingData = new GalaxyRankingModel();
         GalaxyModel.tutorialData = new GalaxyTutorialModel();
         GalaxyModel.battleData = new GalaxyBattleData();
         GalaxyModel.portalWarpData = new GalaxyPortalWarpData();
         GalaxyModel.userData = new GalaxyUserData();
         GalaxyModel.stationData = new GalaxyStationData();
         GalaxyModel.outerSpaceSectorData = new GalaxyOuterSpaceSectorData();
         GalaxyModel.outerSpaceSectorStationListData = new GalaxyOuterSpaceSectorStationListData();
         GalaxyModel.questData = new GalaxyQuestData();
         GalaxyModel.messageData = new GalaxyMessageData();
         GalaxyModel.ownerData = new GalaxyOwnerData();
         GalaxyModel.spacePortData = new GalaxySpacePortData();
         GalaxyModel.movingData = new GalaxyMovingData();
         GalaxyModel.eventMovingData = new GalaxyEventMovingData();
         GalaxyModel.configurableFeatureData = new GalaxyConfigurableFeatureData();
         GalaxyModel.honorFinsiherData = new GalaxyHonorFinisherData();
         GalaxyModel.honorTeaserData = new GalaxyHonorTeaserData();
         GalaxyModel.honorTimeData = new GalaxyHonorCycleTimeData();
         GalaxyModel.honorPlayerRankingData = new HonorPlayerRankingData();
         GalaxyModel.honorAllianceRankingData = new HonorAllianceRankingData();
         GalaxyModel.honorLeaderboardData = new HonorLeaderboardData();
         GalaxyModel.ammoData = new AmmoData();
         this.recreateIngameModelComponents();
      }
      
      private function recreateIngameModelComponents() : void
      {
         this.modelObserverManager.unsubscribeAllObserver();
         GalaxyModel.userData.destroy();
         this.modelObserverManager.subscribeOnce(GalaxyModel.userData);
         GalaxyModel.stationData.destroy();
         GalaxyModel.stationData.resetJoindedStations();
         this.modelObserverManager.subscribeOnce(GalaxyModel.stationData);
         this.modelObserverManager.subscribeOnce(GalaxyModel.buildConstructionList);
         this.modelObserverManager.subscribeOnce(GalaxyModel.unitConstructionList);
         GalaxyModel.researchData.destroy();
         this.modelObserverManager.subscribeOnce(GalaxyModel.researchData);
         GalaxyModel.tutorialData.destroy();
         this.modelObserverManager.subscribeOnce(GalaxyModel.tutorialData);
         GalaxyModel.ownerData.destroy();
         this.modelObserverManager.subscribeOnce(GalaxyModel.ownerData);
         GalaxyModel.outerSpaceSectorData.destroy();
         this.modelObserverManager.subscribeOnce(GalaxyModel.outerSpaceSectorData);
         GalaxyModel.battleData.destroy();
         GalaxyModel.portalWarpData.destroy();
         this.modelObserverManager.subscribeOnce(GalaxyModel.portalWarpData);
         GalaxyModel.questData.destroy();
         this.modelObserverManager.subscribeOnce(GalaxyModel.questData);
         GalaxyModel.externalAllianceData.destroy();
         GalaxyModel.ownAllianceData.destroy();
         this.modelObserverManager.subscribeOnce(GalaxyModel.ownAllianceData);
         GalaxyModel.premiumShopData.destroy();
         this.modelObserverManager.subscribeOnce(GalaxyModel.premiumShopData);
         GalaxyModel.playerBooster.destroy();
         this.modelObserverManager.subscribeOnce(GalaxyModel.playerBooster);
         GalaxyModel.spacePortData.destroy();
         this.modelObserverManager.subscribeOnce(GalaxyModel.spacePortData);
         this.modelObserverManager.subscribeOnce(GalaxyModel.movingData);
         GalaxyModel.sessionData.destroy();
         this.modelObserverManager.subscribeOnce(GalaxyModel.sessionData);
         GalaxyModel.configurableFeatureData.destroy();
         this.modelObserverManager.subscribeOnce(GalaxyModel.configurableFeatureData);
         GalaxyModel.dailyCheckin.destroy();
         this.modelObserverManager.subscribeOnce(GalaxyModel.dailyCheckin);
         GalaxyModel.honorTeaserData.destroy();
         this.modelObserverManager.subscribeOnce(GalaxyModel.honorTeaserData);
         GalaxyModel.honorTimeData.destroy();
         this.modelObserverManager.subscribeOnce(GalaxyModel.honorTimeData);
         GalaxyModel.ingameEventData.destroy();
         this.modelObserverManager.subscribeOnce(GalaxyModel.ingameEventData);
         GalaxyModel.messageData.destroy();
         GalaxyModel.chatData.destroy();
         GalaxyModel.rankingData.destroy();
         GalaxyModel.globalInventory.destroy();
         GalaxyModel.ammoData.destroy();
         addEventListener(Event.ENTER_FRAME,this.onEnterFrame);
      }
      
      private function reInitializGame() : void
      {
         if(GalaxyModel.ownerData)
         {
            GalaxyModel.ownerData.destroy();
         }
         this.recreateIngameModelComponents();
      }
      
      private function onEnterFrame(param1:Event) : void
      {
         GalaxyDialogHandler.getInstance().update(getTimer());
         if(this._updateModel)
         {
            this.modelObserverManager.notify(getTimer());
         }
      }
      
      private function initView() : void
      {
         var _loc1_:GalaxyLayoutManager = GalaxyLayoutManager.getInstance();
         _loc1_.initialize(preloaderView);
         addChild(_loc1_);
         _loc1_.changeQualityLevel(GalaxyModel.localData.readQuality());
         BasicLanguageFontManager.getInstance().initFontSwf();
      }
      
      private function initController() : void
      {
         CommandController.instance.executeCommand(BasicController.COMMAND_INITALIZE_CONTROLLER);
         this.layoutManager.layoutSignal.add(this.onChangeLayoutstate);
      }
      
      private function onChangeLayoutstate(param1:int) : void
      {
         this.modelObserverManager.unsubscribe(GalaxyModel.questData);
         this.modelObserverManager.unsubscribe(GalaxyModel.battleData);
         switch(param1)
         {
            case BasicLayoutManager.STATE_CONNECT:
            case BasicLayoutManager.STATE_LOGIN:
            case BasicLayoutManager.STATE_LOAD_ITEMS:
               this._updateModel = false;
               break;
            case Constants_LayoutStates.STATE_TUTORIAL_START:
               this._updateModel = true;
               break;
            case Constants_LayoutStates.STATE_USER_STATION:
               this._updateModel = true;
               this.modelObserverManager.subscribeOnce(GalaxyModel.stationData);
               this.modelObserverManager.subscribeOnce(GalaxyModel.questData);
               this.modelObserverManager.unsubscribe(GalaxyModel.outerSpaceSectorData);
               break;
            case Constants_LayoutStates.STATE_USER_STATION_BUILD_MODE:
               this._updateModel = true;
               this.modelObserverManager.subscribeOnce(GalaxyModel.stationData);
               this.modelObserverManager.subscribeOnce(GalaxyModel.questData);
               this.modelObserverManager.unsubscribe(GalaxyModel.outerSpaceSectorData);
               break;
            case Constants_LayoutStates.STATE_OTHER_STATION:
            case Constants_LayoutStates.STATE_PVE_STATION:
               this._updateModel = true;
               this.modelObserverManager.subscribeOnce(GalaxyModel.stationData);
               this.modelObserverManager.unsubscribe(GalaxyModel.outerSpaceSectorData);
               break;
            case Constants_LayoutStates.STATE_ATTACK:
            case Constants_LayoutStates.STATE_USER_STATION_IN_ATTACK:
               this._updateModel = true;
               this.modelObserverManager.subscribeOnce(GalaxyModel.battleData);
               this.modelObserverManager.subscribeOnce(GalaxyModel.stationData);
               this.modelObserverManager.unsubscribe(GalaxyModel.outerSpaceSectorData);
               break;
            case Constants_LayoutStates.STATE_OUTERSPACESECTOR:
               this._updateModel = true;
               this.modelObserverManager.unsubscribe(GalaxyModel.stationData);
               this.modelObserverManager.subscribeOnce(GalaxyModel.outerSpaceSectorData);
               break;
            default:
               this._updateModel = false;
         }
      }
      
      private function get layoutManager() : GalaxyLayoutManager
      {
         return GalaxyLayoutManager.getInstance();
      }
      
      override protected function get env() : IEnvironmentGlobals
      {
         return EnvGlobalsHandler.globals;
      }
   }
}

