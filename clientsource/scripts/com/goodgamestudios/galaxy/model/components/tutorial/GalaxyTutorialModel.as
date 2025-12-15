package com.goodgamestudios.galaxy.model.components.tutorial
{
   import com.goodgamestudios.basic.controller.BasicController;
   import com.goodgamestudios.basic.model.components.BasicDialogHandler;
   import com.goodgamestudios.commanding.CommandController;
   import com.goodgamestudios.galaxy.constants.Constants_CliendCommands;
   import com.goodgamestudios.galaxy.constants.Constants_Tutorial;
   import com.goodgamestudios.galaxy.constants.GalaxyGameStates;
   import com.goodgamestudios.galaxy.constants.shared.SharedConstants;
   import com.goodgamestudios.galaxy.controller.commandVO.session.C2SOnlineTimeRewardDataVO;
   import com.goodgamestudios.galaxy.controller.commandVO.tutorial.C2SSetTutorialStepVO;
   import com.goodgamestudios.galaxy.factories.TutorialStepCreator;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.GalaxyDialogHandler;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyBasicData;
   import com.goodgamestudios.galaxy.model.components.tutorial.steps.AbstractTutorialStep;
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   import com.goodgamestudios.galaxy.view.dialogs.tutorial.GalaxyTutorialFinisherDialog;
   import com.goodgamestudios.galaxy.view.dialogs.tutorial.properties.GalaxyTutorialFinisherDialogProperties;
   import com.goodgamestudios.galaxy.view.panels.GalaxyActionPanel;
   import com.goodgamestudios.galaxy.view.panels.GalaxyVerificationPanel;
   import com.goodgamestudios.galaxy.view.panels.deco.GalaxyDecoShopPanel;
   import com.goodgamestudios.galaxy.view.panels.intro.GalaxyIntroComicPanel;
   import com.goodgamestudios.galaxy.view.panels.quest.GalaxyQuestPanel;
   import com.goodgamestudios.galaxy.view.tutorial.GalaxyTutorialGuidePanel;
   import com.goodgamestudios.galaxy.view.tutorial.GalaxyTutorialStepStartPanel;
   import com.goodgamestudios.galaxy.view.tutorial.properties.GalaxyTutorialStepStartPanelProperties;
   import com.goodgamestudios.signal.IntSignal;
   import com.goodgamestudios.signal.NoneValueSignal;
   
   public class GalaxyTutorialModel extends GalaxyBasicData
   {
      
      private var stepCreator:TutorialStepCreator;
      
      private var _currentStepId:int;
      
      private var _currentStep:AbstractTutorialStep;
      
      public var tutorialStepChangeSignal:IntSignal = new IntSignal();
      
      public var waitForServerValidation:Boolean;
      
      public var updateTutorialLayoutSignal:NoneValueSignal = new NoneValueSignal();
      
      public var tutorialFinishedSignal:NoneValueSignal = new NoneValueSignal();
      
      public function GalaxyTutorialModel()
      {
         super();
         this.destroy();
         updateInterval = 500;
      }
      
      override public function executeUpdate(param1:Number) : void
      {
         this.updateTutorialLayoutSignal.signal();
         if(this.currentStep)
         {
            this.currentStep.update();
         }
      }
      
      public function initsNeededViewElements() : void
      {
         this.stepCreator = new TutorialStepCreator();
         this.layoutManager.initPanelAtLayer(GalaxyTutorialStepStartPanel.NAME,this.layoutManager.tutorialLayer,new GalaxyTutorialStepStartPanelProperties("",""));
         this.layoutManager.initPanelAtLayer(GalaxyTutorialGuidePanel.NAME,this.layoutManager.tutorialLayer);
         this.layoutManager.initTutorialLayer();
         this.layoutManager.initPanel(GalaxyQuestPanel.NAME);
         this.layoutManager.initPanel(GalaxyDecoShopPanel.NAME);
         this.layoutManager.initPanel(GalaxyActionPanel.NAME);
         this.layoutManager.initPanel(GalaxyIntroComicPanel.NAME);
      }
      
      public function get active() : Boolean
      {
         return this._currentStepId >= Constants_Tutorial.STEP_START && this._currentStepId <= Constants_Tutorial.STEP_BUILD_DECORATION_BUILDING;
      }
      
      public function parseTCS(param1:Object) : void
      {
         if(!param1)
         {
            return;
         }
         this.setCurrentStepId(param1.S);
      }
      
      public function parseTGW(param1:Object) : void
      {
         if(!param1)
         {
            return;
         }
         var _loc2_:GalaxyTutorialFinisherDialogProperties = new GalaxyTutorialFinisherDialogProperties();
         _loc2_.titan = param1.T;
         _loc2_.energy = param1.E;
         _loc2_.silicon = param1.S;
         GalaxyDialogHandler.getInstance().registerDialogs(GalaxyTutorialFinisherDialog.NAME,_loc2_,true,BasicDialogHandler.PRIORITY_HIGH);
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SOnlineTimeRewardDataVO());
      }
      
      public function setCurrentStepId(param1:int, param2:Boolean = false) : void
      {
         if(param2 || this._currentStepId != param1)
         {
            this._currentStepId = param1;
            if(this.layoutManager.isIngame && this._currentStepId > -1)
            {
               this.initTutorialStep();
            }
         }
      }
      
      public function initTutorialStep() : void
      {
         if(this._currentStep)
         {
            this._currentStep.destroy();
         }
         if(this._currentStepId == SharedConstants.TUTORIAL_LAST_STEP)
         {
            this.disposeTutorial();
            return;
         }
         this._currentStep = this.stepCreator.create(this._currentStepId);
         if(this._currentStep)
         {
            this._currentStep.init();
            this.tutorialStepChangeSignal.signal(this._currentStepId);
         }
      }
      
      private function disposeTutorial() : void
      {
         CommandController.instance.executeCommand(BasicController.COMMAND_USERTUNNEL_STATE,GalaxyGameStates.TUTORIAL_STEP + this._currentStepId + "_FINISHED");
         this.destroy();
         this.layoutManager.tutorialLayoutElementsManager.destroy();
         this.layoutManager.state = this.layoutManager.currentState;
         GalaxyDialogHandler.getInstance().blockDialogs = false;
         this.layoutManager.showPanel(GalaxyActionPanel.NAME);
         CommandController.instance.executeCommand(Constants_CliendCommands.COMMAND_HONOR_NEXT_TEASER_SHOW);
         if(!GalaxyModel.userData.hasValidatedEmail)
         {
            this.layoutManager.showPanel(GalaxyVerificationPanel.NAME);
         }
         this.tutorialFinishedSignal.signal();
         GalaxyModel.outerSpaceSectorData.resetAllSectorCacheTime();
      }
      
      public function saveTutorialStep() : void
      {
         var _loc1_:Object = {"S":this._currentStepId};
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SSetTutorialStepVO(_loc1_));
      }
      
      override public function destroy() : void
      {
         if(this._currentStep)
         {
            this._currentStep.destroy();
         }
         this._currentStepId = -1;
         super.destroy();
      }
      
      public function get currentStep() : AbstractTutorialStep
      {
         return this._currentStep;
      }
      
      protected function get layoutManager() : GalaxyLayoutManager
      {
         return GalaxyLayoutManager.getInstance();
      }
      
      public function set currentStepId(param1:int) : void
      {
         this._currentStepId = param1;
      }
      
      public function get currentStepId() : int
      {
         return this._currentStepId;
      }
   }
}

