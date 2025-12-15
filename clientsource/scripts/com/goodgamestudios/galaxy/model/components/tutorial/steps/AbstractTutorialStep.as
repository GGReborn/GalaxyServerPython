package com.goodgamestudios.galaxy.model.components.tutorial.steps
{
   import com.goodgamestudios.basic.controller.BasicController;
   import com.goodgamestudios.commanding.CommandController;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.GalaxyGameStates;
   import com.goodgamestudios.galaxy.constants.enums.bools.TutorialArrowFlipEnum;
   import com.goodgamestudios.galaxy.constants.enums.bools.TutorialArrowMirrowEnum;
   import com.goodgamestudios.galaxy.constants.enums.bools.TutorialArrowUseBoundsEnum;
   import com.goodgamestudios.galaxy.controller.commandVO.quest.C2SQuestActivateVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.GalaxyDialogHandler;
   import com.goodgamestudios.galaxy.model.components.quest.proxy.IQuestProxy;
   import com.goodgamestudios.galaxy.model.components.tutorial.substeps.SubStepVO;
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   import com.goodgamestudios.galaxy.view.dialogs.quest.GalaxyQuestDetailsDialog;
   import com.goodgamestudios.galaxy.view.dialogs.quest.GalaxyQuestPassedDialog;
   import com.goodgamestudios.galaxy.view.dialogs.quest.properties.GalaxyQuestDialogProperties;
   import com.goodgamestudios.galaxy.view.helper.WodPicHelper;
   import com.goodgamestudios.galaxy.view.panels.GalaxyActionPanel;
   import com.goodgamestudios.galaxy.view.panels.GalaxyUserStatePanel;
   import com.goodgamestudios.galaxy.view.panels.deco.GalaxyDecoShopPanel;
   import com.goodgamestudios.galaxy.view.panels.quest.GalaxyQuestPanel;
   import com.goodgamestudios.galaxy.view.tutorial.GalaxyTutorialGuidePanel;
   import com.goodgamestudios.galaxy.view.tutorial.GalaxyTutorialStepStartPanel;
   import com.goodgamestudios.galaxy.world.GalaxyIsoCamera;
   import com.goodgamestudios.galaxy.world.GalaxyIsoMouse;
   import com.goodgamestudios.galaxy.world.GalaxyIsoWorld;
   import com.goodgamestudios.isocore.objects.IsoObject;
   import com.goodgamestudios.signal.IntSignal;
   import com.goodgamestudios.textfield.manager.GoodgameTextFieldManager;
   import com.goodgamestudios.textfield.manager.ITextFieldManager;
   import com.gskinner.motion.GTween;
   import com.gskinner.motion.GTweener;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.geom.Point;
   import flash.utils.getQualifiedClassName;
   
   public class AbstractTutorialStep
   {
      
      public static const AID_START:int = 0;
      
      protected var _subSteps:Vector.<SubStepVO>;
      
      private var _subStepsMinimized:Boolean;
      
      protected var _missionConditionFinished:Boolean;
      
      public var changeCurrentSubStepSignal:IntSignal = new IntSignal();
      
      private var cameraTarget:IsoObject;
      
      private var _npcId:int = 3;
      
      public function AbstractTutorialStep()
      {
         super();
      }
      
      public function init() : void
      {
         this.initButtons();
         this.intSubSteps();
      }
      
      protected function initButtons() : void
      {
         this.actionPanel.panel.btn_buildmenu.enableButton = false;
         this.actionPanel.panel.btn_unitshop.enableButton = false;
         this.actionPanel.panel.btn_research.enableButton = false;
         this.actionPanel.panel.btn_ranking.enableButton = false;
         this.actionPanel.panel.btn_outerspace.enableButton = false;
         this.actionPanel.panel.btn_alliance.enableButton = false;
         this.actionPanel.panel.btn_shop.enableButton = false;
         this.actionPanel.panel.btn_mail.enableButton = false;
         this.actionPanel.panel.btn_inventory.enableButton = false;
         this.actionPanel.warpComponent.enabled = false;
         this.userStatePanel.panel.btn_management.enableButton = false;
         this.actionPanel.panel.btn_buildmenu.toolTipText = Constants_XML_Ids.TUTORIAL_TT_REQUIRED_PROGRESS;
         this.actionPanel.panel.btn_unitshop.toolTipText = Constants_XML_Ids.TUTORIAL_TT_REQUIRED_PROGRESS_SHIPYARD;
         this.actionPanel.panel.btn_research.toolTipText = Constants_XML_Ids.TUTORIAL_TT_REQUIRED_PROGRESS_TECH;
         this.actionPanel.panel.btn_ranking.toolTipText = Constants_XML_Ids.TUTORIAL_TT_REQUIRED_PROGRESS_RANKINGLIST;
         this.actionPanel.panel.btn_outerspace.toolTipText = Constants_XML_Ids.TUTORIAL_TT_REQUIRED_PROGRESS_SECTORMAP;
         this.actionPanel.panel.btn_alliance.toolTipText = Constants_XML_Ids.TUTORIAL_TT_REQUIRED_PROGRESS_ALLIANCE;
         this.actionPanel.panel.btn_shop.toolTipText = Constants_XML_Ids.TUTORIAL_TT_REQUIRED_PROGRESS;
         this.actionPanel.panel.btn_mail.toolTipText = Constants_XML_Ids.TUTORIAL_TT_REQUIRED_PROGRESS;
         this.actionPanel.panel.btn_inventory.toolTipText = Constants_XML_Ids.TUTORIAL_TT_REQUIRED_PROGRESS;
         this.actionPanel.stationSelectionBox.enabled = false;
         this.userStatePanel.panel.btn_management.toolTipText = Constants_XML_Ids.TUTORIAL_TT_REQUIRED_PROGRESS;
      }
      
      public function initButtonsOnCloseStart() : void
      {
         this.actionPanel.panel.btn_buildmenu.enableButton = false;
         this.actionPanel.panel.btn_unitshop.enableButton = false;
         this.actionPanel.panel.btn_outerspace.enableButton = false;
         this.actionPanel.panel.btn_alliance.enableButton = false;
         this.actionPanel.panel.btn_research.enableButton = false;
         this.actionPanel.panel.btn_ranking.enableButton = false;
         this.actionPanel.panel.btn_shop.enableButton = false;
         this.actionPanel.panel.btn_mail.enableButton = false;
         this.actionPanel.panel.btn_inventory.enableButton = false;
         this.actionPanel.warpComponent.enabled = false;
         this.userStatePanel.panel.btn_management.enableButton = false;
         var _loc1_:String = Constants_XML_Ids.TUTORIAL_TT_FOLLOW_INSTRUCTIONS;
         this.actionPanel.panel.btn_buildmenu.toolTipText = _loc1_;
         this.actionPanel.panel.btn_unitshop.toolTipText = _loc1_;
         this.actionPanel.panel.btn_outerspace.toolTipText = _loc1_;
         this.actionPanel.panel.btn_alliance.toolTipText = _loc1_;
         this.actionPanel.panel.btn_research.toolTipText = _loc1_;
         this.actionPanel.panel.btn_ranking.toolTipText = _loc1_;
         this.actionPanel.panel.btn_shop.toolTipText = _loc1_;
         this.actionPanel.panel.btn_mail.toolTipText = _loc1_;
         this.actionPanel.panel.btn_inventory.toolTipText = _loc1_;
         this.userStatePanel.panel.btn_management.toolTipText = _loc1_;
         this.actionPanel.stationSelectionBox.enabled = false;
      }
      
      public function validateUserAction(param1:Object) : Boolean
      {
         return true;
      }
      
      public function startThisStep() : void
      {
         if(!this.layoutManager.isIngame)
         {
            return;
         }
         GalaxyDialogHandler.getInstance().blockDialogs = true;
         this.sendStepStartUserTunnelEvent();
         this.onStart();
         GalaxyDialogHandler.getInstance().blockDialogs = false;
      }
      
      private function sendStepStartUserTunnelEvent() : void
      {
         var _loc1_:String = GalaxyGameStates.TUTORIAL_STEP + GalaxyModel.tutorialData.currentStepId + "_" + this.getClassName;
         CommandController.instance.executeCommand(BasicController.COMMAND_USERTUNNEL_STATE,_loc1_);
      }
      
      private function sendSubStepUserTunnelEvent(param1:int, param2:String) : void
      {
         var _loc3_:String = GalaxyGameStates.TUTORIAL_STEP + GalaxyModel.tutorialData.currentStepId + "_" + param1 + "_" + param2;
         CommandController.instance.executeCommand(BasicController.COMMAND_USERTUNNEL_STATE,_loc3_);
      }
      
      protected function onStart() : void
      {
         this.layoutManager.switchBuildModeInUserStation(false);
         this.layoutManager.stage.addEventListener(Event.RESIZE,this.onUpdateCamera);
      }
      
      private function onUpdateCamera(param1:Event) : void
      {
         if(this.cameraTarget)
         {
            this.moveCameraToObject(this.cameraTarget);
         }
      }
      
      private function moveCameraToObject(param1:IsoObject) : void
      {
         (this.isoWorld.camera as GalaxyIsoCamera).tweenToObject(param1);
         this.cameraTarget = param1;
      }
      
      public function update() : void
      {
      }
      
      public function get substepPanelPosY() : int
      {
         return 535;
      }
      
      public function get substepPanelPosYOffset() : int
      {
         return 105;
      }
      
      protected function intSubSteps() : void
      {
         this._subSteps = new Vector.<SubStepVO>();
         this._subStepsMinimized = true;
         this._missionConditionFinished = false;
      }
      
      public function getSubStepById(param1:int) : SubStepVO
      {
         var _loc2_:SubStepVO = null;
         for each(_loc2_ in this._subSteps)
         {
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function get currentSubStepId() : int
      {
         var _loc2_:SubStepVO = null;
         this._subSteps.reverse();
         var _loc1_:int = 0;
         for each(_loc2_ in this._subSteps)
         {
            if(_loc2_.done)
            {
               _loc1_ = _loc2_.id;
               break;
            }
         }
         this._subSteps.reverse();
         return _loc1_;
      }
      
      protected function setDoneSubStep(param1:int) : void
      {
         var _loc2_:SubStepVO = null;
         for each(_loc2_ in this._subSteps)
         {
            if(_loc2_.id <= param1)
            {
               if(_loc2_.id == param1)
               {
                  this.sendSubStepUserTunnelEvent(_loc2_.id,_loc2_.name);
               }
               _loc2_.done = true;
               this.changeCurrentSubStepSignal.signal(_loc2_.id);
            }
         }
      }
      
      public function setAllDone() : void
      {
         var _loc1_:SubStepVO = null;
         for each(_loc1_ in this._subSteps)
         {
            this.setDoneSubStep(_loc1_.id);
         }
      }
      
      public function get allDone() : Boolean
      {
         var _loc1_:SubStepVO = null;
         for each(_loc1_ in this._subSteps)
         {
            if(!_loc1_.done)
            {
               return false;
            }
         }
         return true;
      }
      
      protected function setSubStep(param1:String, param2:*, param3:Function, param4:Boolean, param5:Array = null) : void
      {
         var _loc6_:SubStepVO = new SubStepVO();
         _loc6_.id = this._subSteps.length + 1;
         _loc6_.name = param1;
         if(param4)
         {
            _loc6_.visibleId = this.visibleSubSteps + 1;
         }
         if(param2 is Function)
         {
            _loc6_.requirements = [param2];
         }
         else
         {
            _loc6_.requirements = param2;
         }
         _loc6_.executive = param3;
         _loc6_.visible = param4;
         _loc6_.textParams = param5;
         this._subSteps.push(_loc6_);
      }
      
      private function get visibleSubSteps() : int
      {
         var _loc2_:SubStepVO = null;
         var _loc1_:int = 0;
         for each(_loc2_ in this._subSteps)
         {
            if(_loc2_.visible)
            {
               _loc1_++;
            }
         }
         return _loc1_;
      }
      
      protected function removeSubStep(param1:int) : void
      {
         var _loc2_:SubStepVO = null;
         var _loc3_:int = 0;
         while(_loc3_ < this._subSteps.length)
         {
            _loc2_ = this._subSteps[_loc3_];
            if(_loc2_.id == param1)
            {
               this._subSteps.splice(_loc3_,1);
               return;
            }
            _loc3_++;
         }
      }
      
      public function revertToSubStepId(param1:int) : void
      {
         var _loc2_:SubStepVO = null;
         for each(_loc2_ in this._subSteps)
         {
            if(_loc2_.id > param1)
            {
               _loc2_.done = false;
            }
         }
         if(_loc2_)
         {
            this.changeCurrentSubStepSignal.signal(_loc2_.id);
         }
      }
      
      public function revertLastDoneSubStep() : void
      {
         var _loc1_:SubStepVO = null;
         this._subSteps.reverse();
         for each(_loc1_ in this._subSteps)
         {
            if(_loc1_.done)
            {
               _loc1_.done = false;
               break;
            }
         }
         this._subSteps.reverse();
         if(_loc1_)
         {
            this.changeCurrentSubStepSignal.signal(_loc1_.id);
         }
      }
      
      public function resetSubSteps() : void
      {
         var _loc1_:SubStepVO = null;
         for each(_loc1_ in this._subSteps)
         {
            _loc1_.done = false;
         }
         if(_loc1_)
         {
            this.changeCurrentSubStepSignal.signal(_loc1_.id);
         }
      }
      
      public function get currentActivSubStepID() : int
      {
         var _loc2_:SubStepVO = null;
         var _loc3_:int = 0;
         var _loc1_:Vector.<SubStepVO> = new Vector.<SubStepVO>();
         for each(_loc2_ in GalaxyModel.tutorialData.currentStep.subSteps)
         {
            if(_loc2_.visible)
            {
               _loc1_.push(_loc2_);
            }
         }
         _loc3_ = 0;
         while(_loc3_ < _loc1_.length)
         {
            _loc2_ = _loc1_[_loc3_];
            if(_loc2_.done)
            {
               if(_loc3_ + 1 < _loc1_.length)
               {
                  if(!_loc1_[_loc3_ + 1].done)
                  {
                     return _loc1_[_loc3_ + 1].id;
                  }
               }
            }
            _loc3_++;
         }
         return _loc1_[0].id;
      }
      
      public function get currentActivSubStepVO() : SubStepVO
      {
         var _loc2_:SubStepVO = null;
         var _loc3_:int = 0;
         var _loc1_:Vector.<SubStepVO> = new Vector.<SubStepVO>();
         for each(_loc2_ in GalaxyModel.tutorialData.currentStep.subSteps)
         {
            if(_loc2_.visible)
            {
               _loc1_.push(_loc2_);
            }
         }
         _loc3_ = 0;
         while(_loc3_ < _loc1_.length)
         {
            _loc2_ = _loc1_[_loc3_];
            if(_loc2_.done)
            {
               if(_loc3_ + 1 < _loc1_.length)
               {
                  if(!_loc1_[_loc3_ + 1].done)
                  {
                     return _loc1_[_loc3_ + 1];
                  }
               }
            }
            _loc3_++;
         }
         return _loc1_[0];
      }
      
      public function lastDoneVisibleSubstep() : SubStepVO
      {
         var _loc2_:SubStepVO = null;
         var _loc3_:int = 0;
         var _loc1_:Vector.<SubStepVO> = new Vector.<SubStepVO>();
         for each(_loc2_ in GalaxyModel.tutorialData.currentStep.subSteps)
         {
            if(_loc2_.visible)
            {
               _loc1_.push(_loc2_);
            }
         }
         _loc3_ = 0;
         while(_loc3_ < _loc1_.length)
         {
            _loc2_ = _loc1_[_loc3_];
            if(_loc2_.done)
            {
               if(_loc3_ + 1 < _loc1_.length)
               {
                  if(!_loc1_[_loc3_ + 1].done)
                  {
                     return _loc1_[_loc3_ + 1];
                  }
               }
            }
            _loc3_++;
         }
         return _loc1_[_loc1_.length - 1];
      }
      
      public function get subSteps() : Vector.<SubStepVO>
      {
         return this._subSteps;
      }
      
      protected function tweenMap(param1:Point, param2:Point, param3:int = 1) : void
      {
         if(param2 == null)
         {
            param2 = (this.layoutManager.isoScreen.isoWorld.camera as GalaxyIsoCamera).getCenteredPosition();
         }
         if(param1 != null)
         {
            this.layoutManager.isoScreen.isoWorld.worldLayer.x = param1.x;
            this.layoutManager.isoScreen.isoWorld.worldLayer.y = param1.y;
         }
         GTweener.removeTweens(this.layoutManager.isoScreen.isoWorld.worldLayer);
         GTweener.to(this.layoutManager.isoScreen.isoWorld.worldLayer,param3,{
            "x":param2.x,
            "y":param2.y
         },{"onComplete":this.onCompleteMapTween});
         this.isoWorld.mouse.deactivate();
      }
      
      protected function onCompleteMapTween(param1:GTween) : void
      {
         this.isoWorld.mouse.activate();
         (this.isoWorld.mouse as GalaxyIsoMouse).battleToolManager.initManager();
         (this.isoWorld.mouse as GalaxyIsoMouse).battleToolManager.createUnitPlacementTool();
      }
      
      public function setTipCharacter(param1:MovieClip, param2:Boolean = false) : MovieClip
      {
         WodPicHelper.addWodPicWithClassName("Npc_" + this._npcId + (param2 ? "_Preview" : ""),param1);
         param1.scaleX = param1.scaleY = 0.8;
         return param1;
      }
      
      public function setQuestPreviewCharacter(param1:MovieClip, param2:Boolean) : MovieClip
      {
         if(GalaxyModel.questData.visiblePanelQuests.length > 0)
         {
            WodPicHelper.addWodPicWithClassName(GalaxyModel.questData.visiblePanelQuests[0].npcClassNames(true)[0],param1);
            return param1;
         }
         return this.setTipCharacter(param1,true);
      }
      
      public function setQuestCharacter(param1:MovieClip) : MovieClip
      {
         if(GalaxyModel.questData.visiblePanelQuests.length > 0)
         {
            WodPicHelper.addWodPicWithClassName(GalaxyModel.questData.visiblePanelQuests[0].npcClassNames()[0],param1);
            param1.scaleX = param1.scaleY = 0.8;
            return param1;
         }
         return this.setTipCharacter(param1);
      }
      
      public function getTutorialCopyText(param1:int = 1) : String
      {
         return GalaxyModel.tutorialData.currentStepId + "_" + param1 + Constants_XML_Ids.TUTORIAL_COPY;
      }
      
      protected function getQuestInfoText(param1:int) : String
      {
         return param1 + Constants_XML_Ids.QUEST_INFO;
      }
      
      protected function getQuestStarterText(param1:int) : String
      {
         return param1 + Constants_XML_Ids.QUEST_STARTER + "_1";
      }
      
      public function processUserInteraction(param1:Function) : void
      {
         var _loc3_:SubStepVO = null;
         var _loc4_:Function = null;
         if(!this.missionConditionFinished)
         {
            this.resetSubSteps();
         }
         var _loc2_:Boolean = false;
         for each(_loc3_ in this._subSteps)
         {
            for each(_loc4_ in _loc3_.requirements)
            {
               if(_loc4_ == param1)
               {
                  _loc2_ = true;
                  this.setDoneSubStep(_loc3_.id);
                  if(_loc3_.executive != null)
                  {
                     _loc3_.executive.call();
                  }
               }
            }
         }
         if(!_loc2_ && !this.missionConditionFinished)
         {
            this.init();
            this.startThisStep();
         }
      }
      
      protected function onCloseStepStart() : void
      {
         GalaxyModel.tutorialData.currentStep.processUserInteraction(this.onCloseStepStart);
      }
      
      public function showFinisher() : void
      {
         var _loc1_:GalaxyQuestDialogProperties = new GalaxyQuestDialogProperties();
         _loc1_.questProxy = GalaxyModel.questData.visiblePanelQuests[0];
         this.layoutManager.showDialog(GalaxyQuestPassedDialog.NAME,_loc1_);
      }
      
      public function showQuestDetail() : void
      {
         var _loc1_:GalaxyQuestDialogProperties = new GalaxyQuestDialogProperties();
         var _loc2_:IQuestProxy = GalaxyModel.questData.visiblePanelQuests[0];
         var _loc3_:Object = new Object();
         _loc3_.QID = _loc2_.wodId;
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SQuestActivateVO(_loc3_));
         _loc1_.questProxy = _loc2_;
         this.layoutManager.showDialog(GalaxyQuestDetailsDialog.NAME,_loc1_);
      }
      
      protected function showArrorOnFirstQuest() : void
      {
         this.layoutManager.tutorialLayoutElementsManager.addTutorialArrow(this.questPanel.panel,TutorialArrowMirrowEnum.Use,TutorialArrowFlipEnum.DontUse,-20,120,TutorialArrowUseBoundsEnum.Use);
      }
      
      protected function showHighliteOnFirstQuest() : void
      {
         this.layoutManager.tutorialLayoutElementsManager.spotOnElement(this.questPanel.panel,1,-50,-60);
      }
      
      public function saveStep() : void
      {
         this.initButtons();
         GalaxyModel.tutorialData.saveTutorialStep();
      }
      
      public function destroy() : void
      {
         this.cameraTarget = null;
         this.layoutManager.stage.removeEventListener(Event.RESIZE,this.onUpdateCamera);
      }
      
      public function get getClassName() : String
      {
         return getQualifiedClassName(this).match("[^:]*$")[0];
      }
      
      public function get toCreateElementWodId() : int
      {
         return 0;
      }
      
      public function get subStepsMinimized() : Boolean
      {
         return this._subStepsMinimized;
      }
      
      public function set subStepsMinimized(param1:Boolean) : void
      {
         this._subStepsMinimized = param1;
      }
      
      public function get missionConditionFinished() : Boolean
      {
         return this._missionConditionFinished;
      }
      
      protected function get textfieldManager() : ITextFieldManager
      {
         return GoodgameTextFieldManager.getInstance();
      }
      
      protected function get stepStartPanel() : GalaxyTutorialStepStartPanel
      {
         return this.layoutManager.getPanel(GalaxyTutorialStepStartPanel.NAME) as GalaxyTutorialStepStartPanel;
      }
      
      protected function get questPanel() : GalaxyQuestPanel
      {
         return this.layoutManager.getPanel(GalaxyQuestPanel.NAME) as GalaxyQuestPanel;
      }
      
      protected function get actionPanel() : GalaxyActionPanel
      {
         return this.layoutManager.getPanel(GalaxyActionPanel.NAME) as GalaxyActionPanel;
      }
      
      protected function get userStatePanel() : GalaxyUserStatePanel
      {
         return this.layoutManager.getPanel(GalaxyUserStatePanel.NAME) as GalaxyUserStatePanel;
      }
      
      protected function get decoShopPanel() : GalaxyDecoShopPanel
      {
         return this.layoutManager.getPanel(GalaxyDecoShopPanel.NAME) as GalaxyDecoShopPanel;
      }
      
      protected function get tutorialGuidePanel() : GalaxyTutorialGuidePanel
      {
         return this.layoutManager.getPanel(GalaxyTutorialGuidePanel.NAME) as GalaxyTutorialGuidePanel;
      }
      
      protected function get layoutManager() : GalaxyLayoutManager
      {
         return GalaxyLayoutManager.getInstance();
      }
      
      protected function get isoWorld() : GalaxyIsoWorld
      {
         return this.layoutManager.isoScreen.isoWorld;
      }
      
      public function set npcId(param1:int) : void
      {
         this._npcId = param1;
      }
   }
}

