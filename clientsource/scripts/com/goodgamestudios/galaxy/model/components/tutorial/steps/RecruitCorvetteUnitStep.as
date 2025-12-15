package com.goodgamestudios.galaxy.model.components.tutorial.steps
{
   import com.goodgamestudios.galaxy.constants.Constants_Tutorial;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.enums.bools.TutorialArrowFlipEnum;
   import com.goodgamestudios.galaxy.constants.enums.bools.TutorialArrowMirrowEnum;
   import com.goodgamestudios.galaxy.constants.enums.bools.TutorialArrowUseBoundsEnum;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.dialogs.quest.GalaxyQuestDetailsDialog;
   import com.goodgamestudios.galaxy.view.panels.unit.GalaxyUnitShopPanel;
   import com.goodgamestudios.galaxy.view.tutorial.GalaxyTutorialGuidePanel;
   
   public class RecruitCorvetteUnitStep extends AbstractTutorialStep
   {
      
      public static const UNIT_WOD_ID:int = 30000;
      
      public static const OPEN_START:String = "OPEN_START";
      
      public static const CLOSE_START:String = "CLOSE_START";
      
      public static const CLOSE_QUEST:String = "CLOSE_QUEST";
      
      public static const OPEN_UNITSHOP:String = "OPEN_UNITSHOP";
      
      public static const SET_8_UNITS:String = "SET_8_UNITS";
      
      public static const START_RECRUITING:String = "START_RECRUITING";
      
      public static const RECRUITING_COMPLETE:String = "RECRUITING_COMPLETE";
      
      public function RecruitCorvetteUnitStep()
      {
         super();
      }
      
      override public function init() : void
      {
         layoutManager.initPanel(GalaxyUnitShopPanel.NAME);
         super.init();
         this.onStart();
      }
      
      override protected function intSubSteps() : void
      {
         super.intSubSteps();
         setSubStep(OPEN_START,questPanel.onTutorialOpenQuest,this.onOpenQuest,false);
         setSubStep(CLOSE_QUEST,GalaxyQuestDetailsDialog.onTutorialHide,this.onCloseQuest,false);
         setSubStep(OPEN_UNITSHOP,this.unitShop.show,this.processUnitShop,true);
         setSubStep(SET_8_UNITS,this.unitShop.onSelectTutorialUnits,this.onSelectTutorialUnits,false,[Constants_Tutorial.TOCREATEUNITS]);
         setSubStep(START_RECRUITING,GalaxyModel.unitConstructionList.parse_UCL,this.onStartTutorialConstruction,false);
         setSubStep(RECRUITING_COMPLETE,GalaxyModel.constructedUnitsData.parseSAU,this.onRecrutingComplete,false);
      }
      
      override protected function onStart() : void
      {
         super.onStart();
         initButtons();
         showArrorOnFirstQuest();
      }
      
      private function onOpenQuest() : void
      {
         showQuestDetail();
      }
      
      private function onCloseQuest() : void
      {
         layoutManager.showPanel(GalaxyTutorialGuidePanel.NAME);
         layoutManager.tutorialLayoutElementsManager.addTutorialArrow(actionPanel.panel.btn_unitshop,TutorialArrowMirrowEnum.Use);
         layoutManager.tutorialLayoutElementsManager.spotOnElement(actionPanel.panel.btn_unitshop);
         this.initButtonsOnCloseStart();
      }
      
      override public function initButtonsOnCloseStart() : void
      {
         super.initButtonsOnCloseStart();
         actionPanel.panel.btn_unitshop.enableButton = true;
         actionPanel.panel.btn_unitshop.toolTipText = Constants_XML_Ids.BOTTOMHUD_TT_UNITMENU;
      }
      
      private function processUnitShop() : void
      {
         layoutManager.showPanel(GalaxyTutorialGuidePanel.NAME);
         this.unitShop.panel.btn_close.enableButton = false;
         this.unitShop.panel.btn_close.toolTipText = Constants_XML_Ids.TUTORIAL_TT_FOLLOW_INSTRUCTIONS;
         if(missionConditionFinished)
         {
            return;
         }
         layoutManager.tutorialLayoutElementsManager.addTutorialArrow(this.unitShop.panel.selectAmountComponent.btn_max,TutorialArrowMirrowEnum.DontUse,TutorialArrowFlipEnum.Use,-10);
         layoutManager.tutorialLayoutElementsManager.spotOnElement(this.unitShop.panel.selectAmountComponent.btn_max);
      }
      
      private function onSelectTutorialUnits() : void
      {
         layoutManager.showPanel(GalaxyTutorialGuidePanel.NAME);
         layoutManager.tutorialLayoutElementsManager.addTutorialArrow(this.unitShop.panel.btn_build,TutorialArrowMirrowEnum.DontUse,TutorialArrowFlipEnum.Use,-50,15,TutorialArrowUseBoundsEnum.DontUse);
         layoutManager.tutorialLayoutElementsManager.spotOnElement(this.unitShop.panel.btn_build);
      }
      
      private function onStartTutorialConstruction() : void
      {
         layoutManager.hidePanel(GalaxyTutorialGuidePanel.NAME);
         _missionConditionFinished = true;
         this.unitShop.panel.btn_close.enableButton = false;
         this.unitShop.panel.btn_close.toolTipText = Constants_XML_Ids.TUTORIAL_TT_FOLLOW_INSTRUCTIONS;
         layoutManager.tutorialLayoutElementsManager.removeTutorialArrow();
      }
      
      private function onRecrutingComplete() : void
      {
         initButtons();
         layoutManager.tutorialLayoutElementsManager.removeHighlight();
         layoutManager.hidePanel(GalaxyTutorialGuidePanel.NAME);
         layoutManager.hidePanel(GalaxyUnitShopPanel.NAME);
         showArrorOnFirstQuest();
      }
      
      override public function get toCreateElementWodId() : int
      {
         return UNIT_WOD_ID;
      }
      
      private function get unitShop() : GalaxyUnitShopPanel
      {
         return layoutManager.getPanel(GalaxyUnitShopPanel.NAME) as GalaxyUnitShopPanel;
      }
   }
}

