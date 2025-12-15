package com.goodgamestudios.galaxy.view.panels.research
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.SharedBalancing;
   import com.goodgamestudios.galaxy.controller.commandVO.research.C2SCancelResearchVO;
   import com.goodgamestudios.galaxy.controller.commandVO.research.C2SFastCompleteResearchVO;
   import com.goodgamestudios.galaxy.controller.commandVO.research.C2SShowResearchProgressVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.PremiumButtonModel;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyWodData;
   import com.goodgamestudios.galaxy.model.components.tutorial.steps.ResearchLaserDefenceBuildingToLevel1;
   import com.goodgamestudios.galaxy.view.dialogs.worldobject.GalaxyWorldObjectCancelProgressDialog;
   import com.goodgamestudios.galaxy.view.dialogs.worldobject.properties.GalaxyWorldObjectCancelDialogProperties;
   import com.goodgamestudios.galaxy.view.helper.SortButtonVO;
   import com.goodgamestudios.galaxy.view.panels.GalaxyPanel;
   import com.goodgamestudios.galaxy.view.panels.IGalaxyConflictingPanel;
   import com.goodgamestudios.galaxy.view.panels.research.list.GalaxyResearchWOListComponent;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.BaseDefinitionComponent;
   import com.goodgamestudios.galaxy.world.vo.component.ResearchComponent;
   import com.goodgamestudios.stringhelper.TimeStringHelper;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class GalaxyResearchPanel extends GalaxyPanel implements IGalaxyConflictingPanel
   {
      
      public static const NAME:String = "GalaxyResearchPanel";
      
      private var currentCategory:String;
      
      public var researchList:GalaxyResearchWOListComponent;
      
      private var premiumButton:PremiumButtonModel;
      
      public function GalaxyResearchPanel(param1:Sprite)
      {
         super(param1);
         index = PANEL_INDEX_RESEARCH;
         this.initButtonList();
         this.researchList = new GalaxyResearchWOListComponent(this.panel.researchList);
         this.currentCategory = "";
      }
      
      private function initButtonList() : void
      {
         zSortButtonList = new Vector.<SortButtonVO>();
         zSortButtonList.push(new SortButtonVO(Constants_Basic.UNIT_CATEGORY_UNIT,this.panel.researchList.btn_units));
         zSortButtonList.push(new SortButtonVO(Constants_Basic.BUILDING_CATEGORY_DEFENSE,this.panel.researchList.btn_defence));
         zSortButtonList.push(new SortButtonVO(Constants_Basic.BUILDING_CATEGORY_BOOSTER,this.panel.researchList.btn_booster));
      }
      
      override protected function init() : void
      {
         super.init();
         this.panel.progress.btn_cancel.toolTipText = Constants_XML_Ids.RESEARCH_TT_RESEARCH_CANCEL;
         this.panel.progress.btn_instant.toolTipText = Constants_XML_Ids.TERMS_TT_PREMIUM_COMPLETE;
         this.panel.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
         this.panel.progress.btn_cancel.toolTipText = Constants_XML_Ids.RESEARCH_TT_RESEARCH_CANCEL;
         textFieldManager.saveAndSetText(this.panel.txt_title,Constants_XML_Ids.RESEARCH_TITLE_RESEARCH);
         this.premiumButton = new PremiumButtonModel(this.panel.progress.btn_instant);
         loadBackGround(NAME);
      }
      
      private function initButtons() : void
      {
         this.panel.researchList.btn_defence.isSelected = this.currentCategory == Constants_Basic.BUILDING_CATEGORY_DEFENSE;
         this.panel.researchList.btn_units.isSelected = this.currentCategory == Constants_Basic.UNIT_CATEGORY_UNIT;
         this.panel.researchList.btn_booster.isSelected = this.currentCategory == Constants_Basic.BUILDING_CATEGORY_BOOSTER;
         this.panel.researchList.btn_booster.enableButton = !GalaxyModel.tutorialData.active;
         this.panel.researchList.btn_units.enableButton = !GalaxyModel.tutorialData.active;
         this.panel.researchList.btn_booster.enableButton = !GalaxyModel.tutorialData.active;
         zSortButtons(this.panel.researchList);
         setCategoryButtonToTop(this.currentCategory,this.panel.researchList);
      }
      
      override public function show() : void
      {
         super.show();
         this.changeCategory(this.currentCategory);
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SShowResearchProgressVO());
         this.researchList.show();
         layoutManager.lockScreens();
         textFieldManager.saveAndSetText(this.panel.researchList.btn_defence.textField,Constants_XML_Ids.RESEARCH_TT_TAB_DEFENCE);
         textFieldManager.saveAndSetText(this.panel.researchList.btn_units.textField,Constants_XML_Ids.RESEARCH_TT_TAB_UNITS);
         textFieldManager.saveAndSetText(this.panel.researchList.btn_booster.textField,Constants_XML_Ids.RESEARCH_TT_TAB_BOOSTER);
         if(GalaxyModel.tutorialData.active)
         {
            if(GalaxyModel.tutorialData.currentStep is ResearchLaserDefenceBuildingToLevel1)
            {
               this.panel.btn_help.toolTipText = Constants_XML_Ids.TUTORIAL_TT_FOLLOW_INSTRUCTIONS;
               this.panel.btn_help.enableButton = false;
               this.panel.btn_close.enableButton = false;
            }
            GalaxyModel.tutorialData.currentStep.processUserInteraction(this.show);
         }
         else
         {
            this.panel.btn_help.toolTipText = GenericTextIds.COMMON_HELP;
            this.panel.btn_help.enableButton = true;
            this.panel.btn_close.enableButton = true;
            this.panel.progress.btn_cancel.enableButton = true;
         }
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         GalaxyModel.researchData.changeResearchedItemsSignal.add(this.onChangeResearch);
         GalaxyModel.researchData.changeResearchProgressSignal.add(this.onResearchProgress);
      }
      
      override public function hide() : void
      {
         super.hide();
         this.researchList.hide();
         layoutManager.unlockScreens();
      }
      
      override public function removeEventsOnHide() : void
      {
         super.removeEventsOnHide();
         GalaxyModel.researchData.changeResearchedItemsSignal.remove(this.onChangeResearch);
         GalaxyModel.researchData.changeResearchProgressSignal.remove(this.onResearchProgress);
      }
      
      override public function destroy() : void
      {
         this.premiumButton.destroy();
         super.destroy();
      }
      
      private function onChangeResearch(param1:Boolean) : void
      {
         var _loc2_:GalaxyWorldObjectVO = null;
         var _loc3_:ResearchComponent = null;
         var _loc4_:GalaxyWorldObjectVO = null;
         var _loc5_:BaseDefinitionComponent = null;
         this.panel.progress.visible = false;
         this.panel.progress.progress_mask.scaleX = 0;
         textFieldManager.setText(this.panel.progress.txt_currentItem,"");
         textFieldManager.setText(this.panel.progress.txt_progress,"");
         if(!GalaxyModel.researchData.isPaused)
         {
            if(GalaxyModel.researchData.inProgress)
            {
               this.panel.progress.visible = true;
               _loc2_ = GalaxyModel.worldObjectData.createVObyWodIdAndNode(GalaxyWodData.TECHS,GalaxyModel.researchData.inProgressWodId) as GalaxyWorldObjectVO;
               _loc3_ = _loc2_.getComponent(ResearchComponent.TYPE) as ResearchComponent;
               _loc4_ = GalaxyModel.worldObjectData.createVObyWOD(_loc3_.unlocksWodID) as GalaxyWorldObjectVO;
               _loc5_ = _loc4_.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
               this.panel.progress.btn_instant.visible = this.panel.progress.btn_cancel.visible = true;
               textFieldManager.saveAndSetText(this.panel.progress.txt_currentResearch,Constants_XML_Ids.RESEARCH_COPY_RESEARCH_CURRENT);
               textFieldManager.saveAndSetText(this.panel.progress.txt_currentItem,_loc5_.baseID + "_" + _loc2_.group.toLowerCase() + "_name");
               _loc2_.destroy();
            }
            else
            {
               this.panel.progress.visible = true;
               this.panel.progress.btn_instant.visible = this.panel.progress.btn_cancel.visible = false;
               textFieldManager.saveAndSetText(this.panel.progress.txt_currentResearch,Constants_XML_Ids.RESEARCH_COPY_RESEARCH_CURRENT_INACTIVE);
            }
         }
         this.researchList.fillItemsByGroup();
      }
      
      private function onResearchProgress() : void
      {
         this.panel.progress.visible = true;
         var _loc1_:Number = SharedBalancing.calcPremiumForTimeInSeconds(GalaxyModel.researchData.progressTimeLeftInSeconds,GalaxyModel.userData.userXP);
         textFieldManager.saveAndSetText(this.panel.progress.btn_instant.textField,Constants_XML_Ids.BUTTON_PREMIUM_COMPLETE);
         this.premiumButton.premiumCosts = _loc1_;
         textFieldManager.setText(this.panel.progress.txt_progress,TimeStringHelper.getShortTimeStringBySeconds(GalaxyModel.researchData.progressTimeLeftInSeconds,TimeStringHelper.HOURS_MINUTES_SECONDS_FORMAT));
         this.panel.progress.progress_mask.scaleX = GalaxyModel.researchData.progressInPercent;
      }
      
      public function changeCategory(param1:String) : void
      {
         if(param1 == "")
         {
            if(GalaxyModel.tutorialData.active)
            {
               param1 = Constants_Basic.BUILDING_CATEGORY_DEFENSE;
            }
            else
            {
               param1 = Constants_Basic.UNIT_CATEGORY_UNIT;
            }
         }
         this.currentCategory = param1;
         this.initButtons();
         this.researchList.changeCategory(param1);
      }
      
      private function onInstantResearch() : void
      {
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SFastCompleteResearchVO());
      }
      
      private function onCancelResearchProgress() : void
      {
         var _loc2_:GalaxyWorldObjectCancelDialogProperties = null;
         var _loc1_:GalaxyWorldObjectVO = GalaxyModel.worldObjectData.createVObyWodIdAndNode(GalaxyWodData.TECHS,GalaxyModel.researchData.inProgressWodId) as GalaxyWorldObjectVO;
         var _loc3_:String = Constants_XML_Ids.WARNING_TITLE_RESEARCH_CANCEL;
         var _loc4_:String = Constants_XML_Ids.WARNING_COPY_RESEARCH_CANCEL;
         var _loc5_:String = Constants_XML_Ids.WARNING_TT_RESEARCH_CANCEL;
         var _loc6_:String = Constants_XML_Ids.WARNING_BTN_RESEARCH_CANCEL;
         _loc2_ = new GalaxyWorldObjectCancelDialogProperties(1,_loc1_,_loc3_,_loc4_,_loc6_,_loc5_,this.cancelResearch,null,GalaxyModel.researchData.researchCompletedSignal);
         layoutManager.showDialog(GalaxyWorldObjectCancelProgressDialog.NAME,_loc2_);
         _loc1_.destroy();
      }
      
      private function cancelResearch(param1:Object = null) : void
      {
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SCancelResearchVO());
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         if(!(param1.target is BasicButton && !(param1.target as BasicButton).enabled))
         {
            switch(param1.target)
            {
               case this.panel.btn_close:
                  this.hide();
                  break;
               case this.panel.researchList.btn_defence:
                  this.changeCategory(Constants_Basic.BUILDING_CATEGORY_DEFENSE);
                  break;
               case this.panel.researchList.btn_units:
                  this.changeCategory(Constants_Basic.UNIT_CATEGORY_UNIT);
                  break;
               case this.panel.researchList.btn_booster:
                  this.changeCategory(Constants_Basic.BUILDING_CATEGORY_BOOSTER);
                  break;
               case this.panel.progress.btn_cancel:
                  this.onCancelResearchProgress();
                  break;
               case this.panel.progress.btn_instant:
                  this.onInstantResearch();
                  break;
               case this.panel.btn_help:
                  showSimpleHelpDialog(NAME,this.currentCategory);
            }
         }
      }
      
      override public function updatePosition() : void
      {
         if(Boolean(disp) && Boolean(disp.stage))
         {
            super.updatePosition();
            disp.y = disp.stage.stageHeight * 0.5;
            disp.x = disp.stage.stageWidth * 0.5;
         }
      }
      
      public function get blockRingMenu() : Boolean
      {
         return true;
      }
      
      public function get panel() : GalaxyResearch
      {
         return disp as GalaxyResearch;
      }
   }
}

