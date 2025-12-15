package com.goodgamestudios.galaxy.view.panels.quest
{
   import com.goodgamestudios.galaxy.constants.Constants_Quest;
   import com.goodgamestudios.galaxy.constants.Constants_Tutorial;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.controller.commandVO.quest.C2SQuestActivateVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.quest.QuestScrollItemVO;
   import com.goodgamestudios.galaxy.model.components.quest.proxy.IQuestProxy;
   import com.goodgamestudios.galaxy.model.components.tutorial.steps.BuildPopulationBuildingTutorialStep;
   import com.goodgamestudios.galaxy.view.dialogs.quest.GalaxyQuestDetailsDialog;
   import com.goodgamestudios.galaxy.view.dialogs.quest.GalaxyQuestPassedDialog;
   import com.goodgamestudios.galaxy.view.dialogs.quest.GalaxyQuestStoryNewDialog;
   import com.goodgamestudios.galaxy.view.dialogs.quest.properties.GalaxyQuestDialogProperties;
   import com.goodgamestudios.galaxy.view.panels.GalaxyPanel;
   import com.goodgamestudios.galaxy.view.panels.dailyquest.GalaxyDailyQuestPanel;
   import com.goodgamestudios.ui.scrolllist.ScrollItemEvent;
   import com.gskinner.motion.GTweener;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   
   public class GalaxyQuestPanel extends GalaxyPanel
   {
      
      public static const NAME:String = "GalaxyQuestPanel";
      
      private const OPEN_X:Number = 74;
      
      public var questScrollList:GalaxyQuestScrollList;
      
      private const SCROLL_STEP_MISSIONLIST:int = 1;
      
      private var isFadedOut:Boolean;
      
      public function GalaxyQuestPanel(param1:DisplayObject)
      {
         super(param1);
         index = PANEL_INDEX_QUEST;
      }
      
      override protected function init() : void
      {
         this.questScrollList = new GalaxyQuestScrollList(this.panel.mc_itemContainer,this.panel);
         this.questScrollList.scrollItemClass = GalaxyQuestPanelScrollItem;
         this.questScrollList.scrollStep = this.SCROLL_STEP_MISSIONLIST;
         disp.x = this.OPEN_X;
         this.isFadedOut = true;
         this.panel.btn_open.toolTipText = Constants_XML_Ids.QUESTMENU_TT_COLLAPSE;
         this.panel.dailyButtonLayer.btn_daily_mission.toolTipText = Constants_XML_Ids.DAILYQUEST_TT_DAILYQUEST;
         super.init();
         this.handleDailyButtonState();
      }
      
      override public function addEventsOnInit() : void
      {
         super.addEventsOnInit();
         GalaxyModel.dailyCheckin.calendarUpdatedSignal.add(this.handleDailyButtonState);
         GalaxyModel.questData.dailyQuestPanelThresholdSignal.add(this.handleDailyButtonState);
         GalaxyModel.questData.dailyQuestPanelHideSignal.add(this.deactivateDailyButton);
      }
      
      override public function show() : void
      {
         if(GalaxyModel.tutorialData.active && GalaxyModel.tutorialData.currentStep is BuildPopulationBuildingTutorialStep)
         {
            return;
         }
         super.show();
         this.fillMissionList();
         this.checkDailyMissionButtonLayerVisibility(GalaxyModel.userData.userLevel);
      }
      
      override public function addEventsOnShow() : void
      {
         GalaxyModel.questData.questListChangedSignal.add(this.onQuestListChanged);
         GalaxyModel.questData.newAutomaticActivatedQuestSignal.add(this.onNewAutomaticActivatedQuest);
         this.questScrollList.addEventListener(ScrollItemEvent.CLICK,this.onMissionItemClick);
         GalaxyModel.userData.levelUpChangeSignal.add(this.checkDailyMissionButtonLayerVisibility);
         super.addEventsOnShow();
      }
      
      override public function removeEventsOnHide() : void
      {
         GalaxyModel.questData.questListChangedSignal.remove(this.onQuestListChanged);
         GalaxyModel.questData.newAutomaticActivatedQuestSignal.remove(this.onNewAutomaticActivatedQuest);
         this.questScrollList.removeEventListener(ScrollItemEvent.CLICK,this.onMissionItemClick);
         GalaxyModel.userData.levelUpChangeSignal.remove(this.checkDailyMissionButtonLayerVisibility);
         super.removeEventsOnHide();
      }
      
      override public function destroy() : void
      {
         this.questScrollList.remove();
         super.destroy();
      }
      
      override public function removeEventsOnDestroy() : void
      {
         GalaxyModel.dailyCheckin.calendarUpdatedSignal.remove(this.handleDailyButtonState);
         GalaxyModel.questData.dailyQuestPanelThresholdSignal.remove(this.handleDailyButtonState);
         GalaxyModel.questData.dailyQuestPanelHideSignal.remove(this.deactivateDailyButton);
         super.removeEventsOnDestroy();
      }
      
      private function checkDailyMissionButtonLayerVisibility(param1:int) : void
      {
         if(param1 >= Constants_Tutorial.DAILY_MISSIONS_FROM_LEVEL && !GalaxyModel.tutorialData.active)
         {
            this.panel.dailyButtonLayer.visible = true;
         }
         else
         {
            this.panel.dailyButtonLayer.visible = false;
         }
      }
      
      private function fadeIn() : void
      {
         GTweener.removeTweens(disp);
         GTweener.to(disp,0.1,{"x":0});
         this.isFadedOut = false;
         this.panel.btn_open.toolTipText = Constants_XML_Ids.QUESTMENU_TT_EXPAND;
      }
      
      private function fadeOut() : void
      {
         GTweener.removeTweens(disp);
         GTweener.to(disp,0.1,{"x":this.OPEN_X});
         this.isFadedOut = true;
         this.panel.btn_open.toolTipText = Constants_XML_Ids.QUESTMENU_TT_COLLAPSE;
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         if(param1.target is BasicButton && !(param1.target as BasicButton).enabled)
         {
            return;
         }
         super.onClick(param1);
         switch(param1.target)
         {
            case this.panel.btn_open:
               this.toggleFading();
               break;
            case this.panel.dailyButtonLayer.btn_daily_mission:
               layoutManager.showPanel(GalaxyDailyQuestPanel.NAME);
         }
      }
      
      private function activateDailyButton() : void
      {
         this.panel.dailyButtonLayer.btn_daily_mission.modifiedState = true;
      }
      
      private function deactivateDailyButton() : void
      {
         this.panel.dailyButtonLayer.btn_daily_mission.modifiedState = false;
      }
      
      private function handleDailyButtonState() : void
      {
         if(GalaxyModel.dailyCheckin.isCurrentDayCheckedIn)
         {
            this.deactivateDailyButton();
            if(!GalaxyModel.questData.allAvailableDailyQuestRewardsCollected)
            {
               this.activateDailyButton();
            }
         }
         else
         {
            this.activateDailyButton();
         }
      }
      
      private function toggleFading() : void
      {
         if(this.isFadedOut)
         {
            this.fadeIn();
         }
         else
         {
            this.fadeOut();
         }
      }
      
      protected function onMissionItemClick(param1:ScrollItemEvent) : void
      {
         var _loc2_:QuestScrollItemVO = param1.scrollItem.scrollItemVO as QuestScrollItemVO;
         var _loc3_:IQuestProxy = _loc2_.questProxy;
         this.setCurrentQuest(_loc3_);
         this.questScrollList.setActiveItemVO(_loc2_.id,true);
         this.checkAndSandQuestActivation(_loc3_);
      }
      
      private function setCurrentQuest(param1:IQuestProxy) : void
      {
         var _loc2_:GalaxyQuestDialogProperties = new GalaxyQuestDialogProperties();
         if(param1.questType == Constants_Quest.MISSIONTYPE_STARTER)
         {
            if(!GalaxyModel.tutorialData.active)
            {
               _loc2_ = new GalaxyQuestDialogProperties();
               _loc2_.questProxy = param1;
               layoutManager.showDialog(GalaxyQuestStoryNewDialog.NAME,_loc2_);
            }
            else
            {
               this.onTutorialOpenQuest();
            }
         }
         else if(param1.isDone)
         {
            _loc2_.questProxy = param1;
            layoutManager.showDialog(GalaxyQuestPassedDialog.NAME,_loc2_);
         }
         else if(layoutManager.isDialogVisible(GalaxyQuestDetailsDialog))
         {
            GalaxyModel.questData.clickedQuestSignal.signal([param1]);
         }
         else
         {
            _loc2_.questProxy = param1;
            layoutManager.showDialog(GalaxyQuestDetailsDialog.NAME,_loc2_);
            if(GalaxyModel.tutorialData.active)
            {
               this.onTutorialOpenQuest();
            }
         }
      }
      
      private function checkAndSandQuestActivation(param1:IQuestProxy) : void
      {
         var _loc2_:Object = null;
         if(!param1.isActivated)
         {
            _loc2_ = new Object();
            _loc2_.QID = param1.wodId;
            GalaxyModel.smartfoxClient.sendCommandVO(new C2SQuestActivateVO(_loc2_));
         }
      }
      
      public function onTutorialOpenQuest() : void
      {
         GalaxyModel.tutorialData.currentStep.processUserInteraction(this.onTutorialOpenQuest);
      }
      
      private function fillMissionList() : void
      {
         var _loc1_:Boolean = false;
         var _loc3_:IQuestProxy = null;
         var _loc4_:QuestScrollItemVO = null;
         var _loc2_:Vector.<IQuestProxy> = GalaxyModel.questData.visiblePanelQuests;
         this.questScrollList.clear();
         for each(_loc3_ in _loc2_)
         {
            _loc1_ = _loc1_ ? true : _loc3_.isActivated == false || _loc3_.isDone;
            _loc4_ = new QuestScrollItemVO();
            _loc4_.questProxy = _loc3_;
            this.questScrollList.pushContent(_loc4_);
         }
         this.questScrollList.initList(0);
         if(_loc1_ && !this.isFadedOut)
         {
            this.fadeOut();
         }
      }
      
      override public function updatePosition() : void
      {
         if(Boolean(disp) && Boolean(disp.stage))
         {
            super.updatePosition();
            disp.y = 115;
         }
      }
      
      private function onNewAutomaticActivatedQuest(param1:int) : void
      {
         var _loc2_:IQuestProxy = GalaxyModel.questData.getQuestById(param1);
         var _loc3_:GalaxyQuestDialogProperties = new GalaxyQuestDialogProperties();
         _loc3_.questProxy = _loc2_;
         layoutManager.showDialog(GalaxyQuestDetailsDialog.NAME,_loc3_);
      }
      
      private function onQuestListChanged() : void
      {
         if(!this.isFadedOut)
         {
            this.fadeOut();
         }
         this.fillMissionList();
      }
      
      public function get panel() : QuestPanel
      {
         return disp as QuestPanel;
      }
   }
}

