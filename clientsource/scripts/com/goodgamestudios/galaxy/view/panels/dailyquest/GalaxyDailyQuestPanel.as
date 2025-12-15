package com.goodgamestudios.galaxy.view.panels.dailyquest
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.basic.controller.BasicController;
   import com.goodgamestudios.commanding.CommandController;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.GalaxyGameStates;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.components.GalaxyFlashUIComponent;
   import com.goodgamestudios.galaxy.view.helper.SortButtonVO;
   import com.goodgamestudios.galaxy.view.panels.GalaxyPanel;
   import com.goodgamestudios.galaxy.view.panels.IGalaxyConflictingPanel;
   import com.goodgamestudios.galaxy.view.panels.dailyquest.dailycheckin.DailyCheckinComponent;
   import com.goodgamestudios.galaxy.view.panels.dailyquest.dailymission.GalaxyDailyMissionComponent;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   import flash.utils.Dictionary;
   
   public class GalaxyDailyQuestPanel extends GalaxyPanel implements IGalaxyConflictingPanel
   {
      
      public static const NAME:String = "GalaxyDailyQuestPanel";
      
      private const CATEGORY_QUEST:String = "quest";
      
      private const CATEGORY_CHECKIN:String = "checkin";
      
      private var currentCategory:String;
      
      private var layerDict:Dictionary;
      
      public function GalaxyDailyQuestPanel(param1:DisplayObject)
      {
         super(param1);
         index = PANEL_INDEX_DAILY_QUEST;
         this.initButtonList();
         this.currentCategory = "";
      }
      
      override protected function init() : void
      {
         super.init();
         this.layerDict = new Dictionary();
         this.layerDict[this.CATEGORY_QUEST] = new GalaxyDailyMissionComponent(this.dailyQuestPanel.layer_quest);
         this.layerDict[this.CATEGORY_CHECKIN] = new DailyCheckinComponent(this.dailyQuestPanel.layer_dailyCheckin);
         this.dailyQuestPanel.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
         this.dailyQuestPanel.btn_help.toolTipText = GenericTextIds.COMMON_HELP;
      }
      
      private function initButtonList() : void
      {
         zSortButtonList = new Vector.<SortButtonVO>();
         zSortButtonList.push(new SortButtonVO(this.CATEGORY_CHECKIN,this.dailyQuestPanel.btn_checkin));
         zSortButtonList.push(new SortButtonVO(this.CATEGORY_QUEST,this.dailyQuestPanel.btn_dailyquest));
      }
      
      override public function show() : void
      {
         super.show();
         textFieldManager.saveAndSetText(this.dailyQuestPanel.txt_title,Constants_XML_Ids.DAILYQUEST_TITLE_DAILYQUEST);
         textFieldManager.saveAndSetText(this.dailyQuestPanel.btn_dailyquest.textField,Constants_XML_Ids.DAILYQUEST_COPY_DAILYTASKS);
         textFieldManager.saveAndSetText(this.dailyQuestPanel.btn_checkin.textField,Constants_XML_Ids.DAILYQUEST_COPY_DAILYCHECKIN);
         layoutManager.ingameUIComponentManager.hideAllIngameUIComponents();
         layoutManager.lockScreens();
         if(GalaxyModel.dailyCheckin.isCurrentDayCheckedIn)
         {
            this.switchCategory(this.CATEGORY_QUEST);
         }
         else
         {
            this.switchCategory(this.CATEGORY_CHECKIN);
         }
      }
      
      override public function hide() : void
      {
         CommandController.instance.executeCommand(BasicController.COMMAND_USERTUNNEL_STATE,GalaxyGameStates.DAILY_QUEST_CLOSE + this.currentCategory);
         layoutManager.unlockScreens();
         GalaxyModel.questData.dispatchDailyQuestPanelHideSignal();
         super.hide();
      }
      
      private function switchCategory(param1:String) : void
      {
         this.currentCategory = param1;
         this.hideLayers();
         (this.layerDict[this.currentCategory] as GalaxyFlashUIComponent).show();
         this.setTabBtns();
         zSortButtons(this.dailyQuestPanel);
         setCategoryButtonToTop(this.currentCategory,this.dailyQuestPanel);
         CommandController.instance.executeCommand(BasicController.COMMAND_USERTUNNEL_STATE,GalaxyGameStates.DAILY_QUEST_OPEN + this.currentCategory);
      }
      
      private function setTabBtns() : void
      {
         this.dailyQuestPanel.btn_dailyquest.isSelected = this.currentCategory == this.CATEGORY_QUEST;
         this.dailyQuestPanel.btn_checkin.isSelected = this.currentCategory == this.CATEGORY_CHECKIN;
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
            case this.dailyQuestPanel.btn_close:
               this.hide();
               break;
            case this.dailyQuestPanel.btn_dailyquest:
               this.switchCategory(this.CATEGORY_QUEST);
               break;
            case this.dailyQuestPanel.btn_checkin:
               this.switchCategory(this.CATEGORY_CHECKIN);
               break;
            case this.dailyQuestPanel.btn_help:
               showSimpleHelpDialog(NAME + "_" + this.currentCategory);
         }
      }
      
      override public function updatePosition() : void
      {
         if(Boolean(disp) && Boolean(disp.stage))
         {
            super.updatePosition();
            disp.x = disp.stage.stageWidth * 0.5;
            disp.y = disp.stage.stageHeight * 0.5;
         }
      }
      
      public function get blockRingMenu() : Boolean
      {
         return true;
      }
      
      private function hideLayers() : void
      {
         var _loc1_:GalaxyFlashUIComponent = null;
         for each(_loc1_ in this.layerDict)
         {
            _loc1_.hide();
         }
      }
      
      private function get dailyQuestPanel() : DailyQuestPanel
      {
         return disp as DailyQuestPanel;
      }
   }
}

