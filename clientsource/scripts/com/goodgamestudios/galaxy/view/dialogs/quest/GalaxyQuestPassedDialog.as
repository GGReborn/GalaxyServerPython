package com.goodgamestudios.galaxy.view.dialogs.quest
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.basic.controller.BasicController;
   import com.goodgamestudios.commanding.CommandController;
   import com.goodgamestudios.galaxy.constants.Constants_Tutorial;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.GalaxyGameStates;
   import com.goodgamestudios.galaxy.constants.enums.bools.TutorialArrowFlipEnum;
   import com.goodgamestudios.galaxy.constants.enums.bools.TutorialArrowMirrowEnum;
   import com.goodgamestudios.galaxy.constants.enums.bools.TutorialArrowUseBoundsEnum;
   import com.goodgamestudios.galaxy.controller.commandVO.quest.C2SQuestRewardConfirmedVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.GalaxyDialogHandler;
   import com.goodgamestudios.galaxy.model.components.quest.QuestConditionScrollItemVO;
   import com.goodgamestudios.galaxy.model.components.quest.condition.AbstractCondition;
   import com.goodgamestudios.galaxy.model.components.quest.proxy.IQuestProxy;
   import com.goodgamestudios.galaxy.view.components.GalaxyRewardComponent;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyDialog;
   import com.goodgamestudios.galaxy.view.dialogs.quest.properties.GalaxyQuestDialogProperties;
   import com.goodgamestudios.galaxy.view.helper.WodPicHelper;
   import com.goodgamestudios.galaxy.view.panels.quest.GalaxyQuestPanelConditionScrollItem;
   import com.goodgamestudios.ui.scrolllist.ItemScrollList;
   import com.gskinner.motion.GTween;
   import com.gskinner.motion.GTweener;
   import fl.motion.easing.Sine;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class GalaxyQuestPassedDialog extends GalaxyDialog
   {
      
      public static const NAME:String = "GalaxyQuestPassedDialog";
      
      private const MISSIONDETAILSSCROLLSTEP:int = 3;
      
      private const CONDITION_LAYER_STATE_COLLAPSED:int = 1;
      
      private const CONDITION_LAYER_STATE_EXPANDED:int = 2;
      
      private var rewardComponent:GalaxyRewardComponent;
      
      private var conditionList:ItemScrollList;
      
      private const CONDITION_HIDED_Y:Number = 98;
      
      private const CONDITION_SHOWN_Y:Number = -72;
      
      private var conditionLayerState:int;
      
      public function GalaxyQuestPassedDialog(param1:Sprite)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         this.rewardComponent = new GalaxyRewardComponent(this.questPassedDialog.rewardComponent);
         this.rewardComponent.iconScaleFac = 2.5;
         this.conditionList = new ItemScrollList(this.questPassedDialog.conditionLayer.conditionList.mc_itemContainer,this.questPassedDialog.conditionLayer.conditionList);
         this.conditionList.scrollItemClass = GalaxyQuestPanelConditionScrollItem;
         this.conditionList.scrollStep = this.MISSIONDETAILSSCROLLSTEP;
      }
      
      override public function show() : void
      {
         this.questPassedDialog.visible = false;
         this.parseQuestVO(this.questProperties.questProxy);
         this.questPassedDialog.visible = true;
         this.questPassedDialog.conditionLayer.y = this.CONDITION_HIDED_Y;
         this.questPassedDialog.conditionLayer.shadowBorder.visible = false;
         this.questPassedDialog.conditionLayer.btn_slide.arrow.gotoAndStop(1);
         this.questPassedDialog.conditionLayer.btn_slide.toolTipText = Constants_XML_Ids.QUESTMENU_TT_TASK_EXPAND;
         this.conditionLayerState = this.CONDITION_LAYER_STATE_COLLAPSED;
         super.show();
      }
      
      override public function destroy() : void
      {
         this.conditionList.remove();
         super.destroy();
      }
      
      private function parseQuestVO(param1:IQuestProxy) : void
      {
         this.questPassedDialog.btn_close.enableButton = true;
         if(GalaxyModel.tutorialData.active)
         {
            CommandController.instance.executeCommand(BasicController.COMMAND_USERTUNNEL_STATE,GalaxyGameStates.QUEST_FINISHED_OPEN + param1.wodId);
            layoutManager.tutorialLayoutElementsManager.addTutorialArrow(this.questPassedDialog.btn_ok,TutorialArrowMirrowEnum.DontUse,TutorialArrowFlipEnum.DontUse,-10,-10,TutorialArrowUseBoundsEnum.DontUse);
            if(GalaxyModel.tutorialData.currentStepId <= Constants_Tutorial.STEP_BUILD_ENERGY_BUILDING)
            {
               layoutManager.tutorialLayoutElementsManager.spotOnElement(this.questPassedDialog.btn_ok,3.4,-265,-135);
            }
            this.questPassedDialog.btn_close.enableButton = false;
         }
         textFieldManager.saveAndSetText(this.questPassedDialog.btn_ok.textField,Constants_XML_Ids.QUESTMENU_BTN_COLLECT);
         this.questPassedDialog.btn_ok.toolTipText = Constants_XML_Ids.QUESTMENU_TT_COLLECT;
         this.questPassedDialog.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
         textFieldManager.saveAndSetText(this.questPassedDialog.txt_title,Constants_XML_Ids.QUESTMENU_TITLE_QUESTFINISHER);
         textFieldManager.saveAndSetText(this.questPassedDialog.txt_quest,param1.questTextStrategy.titleText);
         textFieldManager.saveAndSetText(this.questPassedDialog.txt_copy,param1.questTextStrategy.finishText);
         textFieldManager.saveAndSetText(this.questPassedDialog.conditionLayer.txt_title_conditions,Constants_XML_Ids.QUESTMENU_COPY_TASK);
         this.rewardComponent.setRewards(param1.rewards);
         this.questPassedDialog.npcLayer.npcHolder.clear();
         WodPicHelper.addWodPicWithClassName(param1.npcClassNames()[param1.npcClassNames().length - 1] + "_Preview",this.questPassedDialog.npcLayer.npcHolder,0,0,1,true);
         this.parseConditions(param1);
      }
      
      private function parseConditions(param1:IQuestProxy) : void
      {
         var _loc3_:AbstractCondition = null;
         var _loc4_:QuestConditionScrollItemVO = null;
         this.conditionList.clear();
         var _loc2_:Vector.<AbstractCondition> = param1.conditions;
         for each(_loc3_ in _loc2_)
         {
            _loc4_ = new QuestConditionScrollItemVO();
            _loc4_.condition = _loc3_;
            this.conditionList.pushContent(_loc4_);
         }
         this.conditionList.initList(0);
      }
      
      private function sendFinishedQuest() : void
      {
         var _loc1_:IQuestProxy = this.questProperties.questProxy;
         var _loc2_:Object = new Object();
         _loc2_.QID = _loc1_.wodId;
         GalaxyDialogHandler.getInstance().blockDialogs = true;
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SQuestRewardConfirmedVO(_loc2_));
         if(GalaxyModel.tutorialData.active)
         {
            GalaxyModel.tutorialData.currentStep.saveStep();
         }
         CommandController.instance.executeCommand(BasicController.COMMAND_USERTUNNEL_STATE,GalaxyGameStates.QUEST_REWARD_PICKUP + _loc1_.questType.toLowerCase() + "_" + _loc1_.wodId);
      }
      
      private function toggleCondtions() : void
      {
         GTweener.removeTweens(this.questPassedDialog.conditionLayer);
         if(this.conditionLayerState == this.CONDITION_LAYER_STATE_EXPANDED)
         {
            GTweener.to(this.questPassedDialog.conditionLayer,0.5,{"y":this.CONDITION_HIDED_Y},{"ease":Sine.easeIn});
            this.questPassedDialog.conditionLayer.btn_slide.arrow.gotoAndStop(1);
            this.questPassedDialog.conditionLayer.shadowBorder.visible = false;
            this.questPassedDialog.conditionLayer.btn_slide.toolTipText = Constants_XML_Ids.QUESTMENU_TT_TASK_EXPAND;
            this.conditionLayerState = this.CONDITION_LAYER_STATE_COLLAPSED;
         }
         else
         {
            GTweener.to(this.questPassedDialog.conditionLayer,0.5,{"y":this.CONDITION_SHOWN_Y},{
               "ease":Sine.easeOut,
               "onComplete":this.showShadowBorder
            });
            this.questPassedDialog.conditionLayer.btn_slide.arrow.gotoAndStop(2);
            this.questPassedDialog.conditionLayer.btn_slide.toolTipText = Constants_XML_Ids.QUESTMENU_TT_TASK_COLLAPSE;
            this.conditionLayerState = this.CONDITION_LAYER_STATE_EXPANDED;
         }
      }
      
      private function showShadowBorder(param1:GTween = null) : void
      {
         this.questPassedDialog.conditionLayer.shadowBorder.visible = true;
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         if(param1.target is BasicButton && (!(param1.target as BasicButton).enabled || (param1.target as BasicButton).isSelected))
         {
            return;
         }
         switch(param1.target)
         {
            case this.questPassedDialog.btn_close:
               hide();
               break;
            case this.questPassedDialog.conditionLayer.btn_slide:
               this.toggleCondtions();
               break;
            case this.questPassedDialog.btn_ok:
               this.sendFinishedQuest();
               hide();
         }
         super.onClick(param1);
      }
      
      override public function updatePosition() : void
      {
         if(Boolean(disp) && Boolean(disp.stage))
         {
            if(Boolean(disp) && Boolean(disp.stage))
            {
               setDialogPosition(600,348);
            }
         }
      }
      
      public function get questProperties() : GalaxyQuestDialogProperties
      {
         return properties as GalaxyQuestDialogProperties;
      }
      
      public function get questPassedDialog() : QuestPassedDialog
      {
         return disp as QuestPassedDialog;
      }
   }
}

