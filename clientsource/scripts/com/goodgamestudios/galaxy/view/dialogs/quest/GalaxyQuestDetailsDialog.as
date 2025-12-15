package com.goodgamestudios.galaxy.view.dialogs.quest
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_Quest;
   import com.goodgamestudios.galaxy.constants.Constants_Tutorial;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.enums.bools.TutorialArrowFlipEnum;
   import com.goodgamestudios.galaxy.constants.enums.bools.TutorialArrowMirrowEnum;
   import com.goodgamestudios.galaxy.constants.enums.bools.TutorialArrowUseBoundsEnum;
   import com.goodgamestudios.galaxy.controller.commandVO.quest.C2SQuestSpendVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.quest.condition.AbstractCondition;
   import com.goodgamestudios.galaxy.model.components.quest.proxy.IQuestProxy;
   import com.goodgamestudios.galaxy.model.components.quest.proxy.StoryQuestProxy;
   import com.goodgamestudios.galaxy.view.components.quest.GalaxyQuestStarterHistoryManager;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyDialog;
   import com.goodgamestudios.galaxy.view.dialogs.quest.properties.GalaxyQuestDialogProperties;
   import com.goodgamestudios.galaxy.view.panels.quest.GalaxyQuestPanelDetailsComponent;
   import com.goodgamestudios.galaxy.view.tutorial.GalaxyTutorialStepStartPanel;
   import com.gskinner.motion.GTweener;
   import fl.motion.easing.Sine;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class GalaxyQuestDetailsDialog extends GalaxyDialog
   {
      
      public static const NAME:String = "GalaxyQuestDetailsDialog";
      
      private const HIDED_X:Number = -190.25;
      
      private const SHOWN_X:Number = 264;
      
      private const STATIC_Y:Number = 309.1;
      
      private var dialogStory:GalaxyQuestStarterHistoryManager;
      
      private var questDetailsComponent:GalaxyQuestPanelDetailsComponent;
      
      public function GalaxyQuestDetailsDialog(param1:Sprite)
      {
         super(param1);
      }
      
      public static function onTutorialHide() : void
      {
         GalaxyModel.tutorialData.currentStep.processUserInteraction(onTutorialHide);
      }
      
      override protected function init() : void
      {
         super.init();
         this.questDetailsComponent = new GalaxyQuestPanelDetailsComponent(this.dialog.missionsDetailsComponent);
         this.dialogStory = new GalaxyQuestStarterHistoryManager(this.dialog.missionDialogComponent);
         this.dialog.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
      }
      
      override public function addEventsOnShow() : void
      {
         GalaxyModel.questData.clickedQuestSignal.add(this.onClickedQuest);
         GalaxyModel.questData.questDoneSignal.add(this.onQuestDone);
         GalaxyModel.questData.conditionProgressedSignal.add(this.onProgressedQuest);
         this.questDetailsComponent.spendbtnClickedSignal.add(this.onSpendBtnClicked);
         super.addEventsOnShow();
      }
      
      override public function removeEventsOnHide() : void
      {
         GalaxyModel.questData.conditionProgressedSignal.remove(this.onProgressedQuest);
         GalaxyModel.questData.questDoneSignal.remove(this.onQuestDone);
         GalaxyModel.questData.clickedQuestSignal.remove(this.onClickedQuest);
         this.questDetailsComponent.spendbtnClickedSignal.remove(this.onSpendBtnClicked);
         super.removeEventsOnHide();
      }
      
      override public function show() : void
      {
         super.show();
         this.questDetailsComponent.show();
         this.dialogStory.show();
         var _loc1_:IQuestProxy = this.questPropterties.questProxy;
         this.setQuest(_loc1_);
         removeBackground();
         this.fadeIn();
         this.dialog.btn_help.toolTipText = GenericTextIds.COMMON_HELP;
         this.dialog.btn_help.enableButton = true;
         textFieldManager.saveAndSetText(this.dialog.missionsDetailsComponent.txt_header,Constants_XML_Ids.QUESTMENU_TITLE_QUEST);
         if(GalaxyModel.tutorialData.active)
         {
            this.dialog.btn_help.toolTipText = Constants_XML_Ids.TUTORIAL_TT_FOLLOW_INSTRUCTIONS;
            this.dialog.btn_help.enableButton = false;
            if(!GalaxyModel.tutorialData.currentStep.missionConditionFinished)
            {
               layoutManager.hidePanel(GalaxyTutorialStepStartPanel.NAME);
               layoutManager.tutorialLayoutElementsManager.addTutorialArrow(this.dialog.btn_close,TutorialArrowMirrowEnum.DontUse,TutorialArrowFlipEnum.DontUse,-10,-10,TutorialArrowUseBoundsEnum.DontUse);
               if(GalaxyModel.tutorialData.currentStepId <= Constants_Tutorial.STEP_BUILD_ENERGY_BUILDING)
               {
                  layoutManager.tutorialLayoutElementsManager.spotOnElement(this.dialog,3,0,-300);
               }
            }
         }
      }
      
      private function fadeIn() : void
      {
         disp.x = this.HIDED_X;
         GTweener.removeTweens(disp);
         GTweener.to(disp,0.1,{"x":this.SHOWN_X},{"ease":Sine.easeInOut});
      }
      
      override public function hide() : void
      {
         this.questDetailsComponent.hide();
         layoutManager.unlockScreens();
         this.dialogStory.hide();
         super.hide();
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         if(param1.target is BasicButton && (param1.target as BasicButton).enabled == false)
         {
            return;
         }
         switch(param1.target)
         {
            case this.dialog.btn_close:
               this.hide();
               if(GalaxyModel.tutorialData.active && !GalaxyModel.tutorialData.currentStep.missionConditionFinished)
               {
                  onTutorialHide();
               }
               break;
            case this.dialog.btn_help:
               showSimpleHelpDialog(NAME);
         }
      }
      
      private function onClickedQuest(param1:Array) : void
      {
         var _loc2_:IQuestProxy = param1[0] as IQuestProxy;
         this.questPropterties.questProxy = _loc2_;
         this.setQuest(_loc2_);
      }
      
      private function onQuestDone(param1:int) : void
      {
         if(param1 == this.questPropterties.questProxy.wodId)
         {
            this.hide();
         }
      }
      
      private function onProgressedQuest(param1:int) : void
      {
         if(param1 == this.questPropterties.questProxy.wodId)
         {
            this.updateDialog(param1);
         }
      }
      
      private function updateDialog(param1:int) : void
      {
         var _loc2_:IQuestProxy = GalaxyModel.questData.getQuestById(param1);
         this.setQuest(_loc2_);
      }
      
      private function onSpendBtnClicked(param1:Object) : void
      {
         var _loc2_:AbstractCondition = param1 as AbstractCondition;
         var _loc3_:IQuestProxy = this.questPropterties.questProxy;
         if(!_loc3_)
         {
            return;
         }
         var _loc4_:Object = new Object();
         _loc4_.CID = _loc2_.id;
         _loc4_.QID = _loc3_.wodId;
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SQuestSpendVO(_loc4_));
      }
      
      private function setQuest(param1:IQuestProxy) : void
      {
         this.questDetailsComponent.setMissionDetails(param1);
         this.dialogStory.resetEntries();
         if(param1.questType == Constants_Quest.MISSIONTYPE_STORY && Boolean(StoryQuestProxy(param1).starterVOList))
         {
            this.dialogStory.slideButtonVisible = true;
            this.dialogStory.addEntrys(StoryQuestProxy(param1).starterVOList);
         }
         else
         {
            this.dialogStory.slideButtonVisible = false;
         }
      }
      
      override public function updatePosition() : void
      {
         disp.y = this.STATIC_Y;
      }
      
      private function get questPropterties() : GalaxyQuestDialogProperties
      {
         return properties as GalaxyQuestDialogProperties;
      }
      
      private function get dialog() : QuestDetailsDialog
      {
         return disp as QuestDetailsDialog;
      }
   }
}

