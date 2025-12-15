package com.goodgamestudios.galaxy.controller.clientCommands
{
   import com.flashdynamix.motion.TweensyGroup;
   import com.goodgamestudios.basic.EnvGlobalsHandler;
   import com.goodgamestudios.basic.IEnvironmentGlobals;
   import com.goodgamestudios.basic.controller.BasicController;
   import com.goodgamestudios.basic.model.BasicModel;
   import com.goodgamestudios.basic.model.components.BasicDialogHandler;
   import com.goodgamestudios.basic.model.vo.InstanceVO;
   import com.goodgamestudios.commanding.CommandController;
   import com.goodgamestudios.commanding.SimpleCommand;
   import com.goodgamestudios.galaxy.constants.Constants_CliendCommands;
   import com.goodgamestudios.galaxy.constants.Constants_LayoutStates;
   import com.goodgamestudios.galaxy.constants.shared.IngameEventType;
   import com.goodgamestudios.galaxy.controller.commandVO.cheat.C2SCheatVO;
   import com.goodgamestudios.galaxy.controller.commandVO.honor.C2SHonorOwnPlayerInfoVO;
   import com.goodgamestudios.galaxy.controller.commandVO.station.C2SRepairAllVO;
   import com.goodgamestudios.galaxy.controller.serverCommands.account.RCLCommand;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.GalaxyDialogHandler;
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   import com.goodgamestudios.galaxy.view.dialogs.tutorial.GalaxyTutorialFinisherDialog;
   import com.goodgamestudios.galaxy.view.dialogs.tutorial.properties.GalaxyTutorialFinisherDialogProperties;
   import com.goodgamestudios.galaxy.view.panels.GalaxyActionPanel;
   import com.goodgamestudios.galaxy.view.panels.intro.GalaxyIntroComicPanel;
   import com.goodgamestudios.galaxy.view.panels.session.GalaxyOnlineTimeRewardButtonPanel;
   import com.goodgamestudios.galaxy.world.objects.background.immobile.ImmobileBackground;
   import com.goodgamestudios.isocore.objects.IsoObject;
   import com.goodgamestudios.math.Random;
   import com.goodgamestudios.net.PingTest;
   import fl.motion.easing.Sine;
   import flash.display.Sprite;
   import flash.system.System;
   
   public class GalaxyExecuteCheatCommand extends SimpleCommand
   {
      
      public function GalaxyExecuteCheatCommand()
      {
         super();
      }
      
      override public function execute(param1:Object = null) : void
      {
         var _loc6_:String = null;
         var _loc7_:String = null;
         var _loc8_:String = null;
         var _loc9_:String = null;
         var _loc10_:Sprite = null;
         var _loc11_:GalaxyTutorialFinisherDialogProperties = null;
         var _loc12_:ImmobileBackground = null;
         var _loc13_:String = null;
         var _loc14_:Array = null;
         var _loc15_:InstanceVO = null;
         var _loc16_:PingTest = null;
         var _loc17_:IsoObject = null;
         var _loc18_:TweensyGroup = null;
         var _loc2_:String = param1[0] as String;
         var _loc3_:Object = {};
         if(_loc2_.charAt(0) == "/")
         {
            _loc3_.C = _loc2_;
            GalaxyModel.smartfoxClient.sendCommandVO(new C2SCheatVO(_loc3_));
            return;
         }
         var _loc4_:Array = String(param1[0]).split("#");
         var _loc5_:String = _loc4_.shift();
         _loc6_ = _loc4_.shift();
         switch(_loc5_.toLowerCase())
         {
            case "join":
               CommandController.instance.executeCommand(Constants_CliendCommands.COMMAND_JOIN_STATION,[_loc6_]);
               break;
            case "pid":
               ((this.layoutManager.getPanel(GalaxyActionPanel.NAME) as GalaxyActionPanel).disp as ActionPanel).cheat.txt_cheat.text = "playerID " + GalaxyModel.userData.playerID;
               break;
            case "fps":
               this.layoutManager.showFPS();
               break;
            case "miner":
               this.layoutManager.showMiner();
               break;
            case "t":
               GalaxyModel.tutorialData.setCurrentStepId(parseInt(_loc6_),true);
               this.layoutManager.initTutorialLayer();
               break;
            case "stoptutorial":
               GalaxyModel.tutorialData.setCurrentStepId(-1,true);
               this.layoutManager.tutorialLayoutElementsManager.destroy();
               this.layoutManager.state = Constants_LayoutStates.STATE_USER_STATION;
               (this.layoutManager.getPanel(GalaxyActionPanel.NAME) as GalaxyActionPanel).enableAllButtons();
               break;
            case "version":
               ((this.layoutManager.getPanel(GalaxyActionPanel.NAME) as GalaxyActionPanel).disp as ActionPanel).cheat.txt_cheat.text = this.env.versionText;
               break;
            case "size":
               ((this.layoutManager.getPanel(GalaxyActionPanel.NAME) as GalaxyActionPanel).disp as ActionPanel).cheat.txt_cheat.text = this.env.frameOneSizeInKB + "/" + this.env.gameFileSize;
               break;
            case "repair":
               GalaxyModel.smartfoxClient.sendCommandVO(new C2SRepairAllVO({"BID":GalaxyModel.userData.stationList.lastViewedOwnStationId}));
               break;
            case "gc":
               System.gc();
               System.gc();
               break;
            case "init":
               _loc3_.C = "/settutorialstep -1";
               GalaxyModel.smartfoxClient.sendCommandVO(new C2SCheatVO(_loc3_));
               _loc3_.C = "/addxp 1001";
               GalaxyModel.smartfoxClient.sendCommandVO(new C2SCheatVO(_loc3_));
               GalaxyModel.tutorialData.setCurrentStepId(-1,true);
               this.layoutManager.tutorialLayoutElementsManager.destroy();
               this.layoutManager.state = Constants_LayoutStates.STATE_USER_STATION;
               (this.layoutManager.getPanel(GalaxyActionPanel.NAME) as GalaxyActionPanel).enableAllButtons();
               break;
            case "reload":
               RCLCommand.reload();
               break;
            case "logout":
               CommandController.instance.executeCommand(BasicController.COMMAND_LOGOUT);
               break;
            case "finisher":
               _loc11_ = new GalaxyTutorialFinisherDialogProperties();
               _loc11_.titan = 111;
               _loc11_.energy = 111;
               _loc11_.silicon = 111;
               GalaxyDialogHandler.getInstance().registerDialogs(GalaxyTutorialFinisherDialog.NAME,_loc11_,true,BasicDialogHandler.PRIORITY_HIGH);
               break;
            case "clearmap":
               GalaxyModel.outerSpaceSectorData.resetAllSectorCacheTime();
               break;
            case "screensaver":
               this.layoutManager.hideAllPanels();
               this.layoutManager.toggleFullscreen();
               break;
            case "goroxevent":
               _loc3_ = {
                  "EI":1,
                  "ET":IngameEventType.GOROXEXPANSION,
                  "D":600,
                  "BID":123456789,
                  "L":2,
                  "A":0
               };
               GalaxyModel.ingameEventData.parseIES(_loc3_);
               break;
            case "cargoevent":
               _loc3_ = {
                  "EI":-1,
                  "ET":IngameEventType.WRACKEDCARRIER,
                  "D":600,
                  "A":0
               };
               GalaxyModel.ingameEventData.parseIES(_loc3_);
               break;
            case "primeactionevent":
               _loc7_ = _loc4_.shift();
               GalaxyModel.ingameEventData.parseIES({
                  "D":_loc6_,
                  "EI":1,
                  "ET":IngameEventType.SPACECASHPRIMEACTION,
                  "C":{"P":_loc7_}
               });
               break;
            case "primetimeevent":
               _loc7_ = _loc4_.shift();
               GalaxyModel.ingameEventData.parseIES({
                  "D":_loc6_,
                  "EI":1,
                  "ET":IngameEventType.PRIMETIME,
                  "P":_loc7_
               });
               break;
            case "dialog":
               this.layoutManager.showDialog(_loc6_);
               break;
            case "moon":
               _loc12_ = this.layoutManager.isoScreen.isoWorld.objectCollection.getObjectsByGroup("Background")[0] as ImmobileBackground;
               _loc12_.funnyMoon();
               break;
            case "onlinetimereward":
               _loc13_ = "7300" + _loc6_;
               _loc3_ = {
                  "OTWI":parseInt(_loc13_),
                  "TLS":200
               };
               GalaxyModel.sessionData.parseOnlineTimeRewardData(_loc3_);
               this.layoutManager.showPanel(GalaxyOnlineTimeRewardButtonPanel.NAME);
               break;
            case "nothing":
               _loc14_ = this.layoutManager.isoScreen.isoWorld.objectCollection.isoObjects;
               for each(_loc17_ in _loc14_)
               {
                  _loc18_ = new TweensyGroup();
                  _loc18_.to(_loc17_.disp,{"alpha":0},1,Sine.easeInOut,Random.float(1,3));
               }
               break;
            case "comic":
               this.layoutManager.showPanel(GalaxyIntroComicPanel.NAME);
               break;
            case "checkinsetdate":
               _loc7_ = _loc4_.shift();
               _loc8_ = _loc4_.shift();
               _loc9_ = _loc4_.shift();
               GalaxyModel.dailyCheckin.applyDateCheat(_loc6_,_loc7_,_loc8_,_loc9_);
               break;
            case "ping":
               _loc15_ = BasicModel.instanceProxy.selectedInstanceVO;
               _loc16_ = new PingTest(_loc15_.ip,_loc15_.port,this.pingTestCallback);
               break;
            case "showhonorteaser":
               GalaxyModel.smartfoxClient.sendCommandVO(new C2SHonorOwnPlayerInfoVO());
               break;
            case "testquests":
               GalaxyModel.questData.testQuest();
               break;
            case "startnlt":
               BasicModel.smartfoxClient.onAvgNetworkLagTimeResponse.add(this.handleAvgNetworkLagTimeResponse);
               BasicModel.smartfoxClient.checkAvgNetworkLagTime(_loc6_ as Number,_loc4_.shift());
               break;
            case "stopnlt":
               BasicModel.smartfoxClient.stopAvgNetworkLagTimer();
               BasicModel.smartfoxClient.onAvgNetworkLagTimeResponse.remove(this.handleAvgNetworkLagTimeResponse);
         }
      }
      
      private function pingTestCallback(param1:Number) : void
      {
         ((this.layoutManager.getPanel(GalaxyActionPanel.NAME) as GalaxyActionPanel).disp as ActionPanel).cheat.txt_cheat.text = param1.toString();
      }
      
      private function handleAvgNetworkLagTimeResponse(param1:Number) : void
      {
         ((this.layoutManager.getPanel(GalaxyActionPanel.NAME) as GalaxyActionPanel).disp as ActionPanel).cheat.txt_cheat.text = param1.toString();
      }
      
      private function get layoutManager() : GalaxyLayoutManager
      {
         return GalaxyLayoutManager.getInstance();
      }
      
      private function get env() : IEnvironmentGlobals
      {
         return EnvGlobalsHandler.globals;
      }
   }
}

