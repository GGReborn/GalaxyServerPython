package com.goodgamestudios.galaxy.model.components.tutorial.steps
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.enums.bools.TutorialArrowFlipEnum;
   import com.goodgamestudios.galaxy.constants.enums.bools.TutorialArrowMirrowEnum;
   import com.goodgamestudios.galaxy.constants.enums.bools.TutorialArrowUseBoundsEnum;
   import com.goodgamestudios.galaxy.controller.serverCommands.research.FCRCommand;
   import com.goodgamestudios.galaxy.controller.serverCommands.research.SRSCommand;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.dialogs.quest.GalaxyQuestDetailsDialog;
   import com.goodgamestudios.galaxy.view.panels.research.GalaxyResearchPanel;
   import com.goodgamestudios.galaxy.view.panels.research.list.GalaxyResearchWOListComponent;
   import com.goodgamestudios.galaxy.view.panels.research.list.GalaxyResearchWOListItemDelegate;
   import com.goodgamestudios.galaxy.view.tutorial.GalaxyTutorialGuidePanel;
   import com.goodgamestudios.galaxy.view.tutorial.GalaxyTutorialStepStartPanel;
   import com.goodgamestudios.galaxy.view.tutorial.properties.GalaxyTutorialStepStartPanelProperties;
   
   public class ResearchLaserDefenceBuildingToLevel1 extends AbstractTutorialStep
   {
      
      public static const BUILDING_WOD_ID:int = 41000;
      
      public static const OPEN_START:String = "OPEN_START";
      
      public static const CLOSE_START:String = "CLOSE_START";
      
      public static const CLOSE_QUEST:String = "CLOSE_QUEST";
      
      public static const OPEN_RESEARCHMENU:String = "OPEN_RESEARCHMENU";
      
      public static const SELECT_BUILDING:String = "SELECT_BUILDING";
      
      public static const START_RESEARCH:String = "START_RESEARCH";
      
      public static const RESEARCH_COMPLETE:String = "RESEARCH_COMPLETE";
      
      public function ResearchLaserDefenceBuildingToLevel1()
      {
         super();
         layoutManager.initPanel(GalaxyResearchPanel.NAME);
      }
      
      override protected function intSubSteps() : void
      {
         super.intSubSteps();
         setSubStep(OPEN_START,questPanel.onTutorialOpenQuest,this.onOpenStart,false);
         setSubStep(CLOSE_START,onCloseStepStart,this.onCloseStart,false);
         setSubStep(CLOSE_QUEST,GalaxyQuestDetailsDialog.onTutorialHide,this.onCloseQuest,false);
         setSubStep(OPEN_RESEARCHMENU,this.researchPanel.show,this.onOpenReserach,true);
         setSubStep(SELECT_BUILDING,GalaxyResearchWOListItemDelegate.onSelectTutorialItem,this.onSelectBuilding,false);
         setSubStep(START_RESEARCH,SRSCommand.checkTutorial,this.onStartResearch,false);
         setSubStep(RESEARCH_COMPLETE,[GalaxyModel.researchData.parseSRI,FCRCommand.checkTutorial],this.onCompleteResearch,false);
      }
      
      override protected function onStart() : void
      {
         super.onStart();
         initButtons();
         showArrorOnFirstQuest();
         if(GalaxyModel.researchData.inProgress)
         {
            layoutManager.showPanel(GalaxyResearchPanel.NAME);
            processUserInteraction(SRSCommand.checkTutorial);
         }
      }
      
      private function onOpenStart() : void
      {
         layoutManager.showPanel(GalaxyTutorialStepStartPanel.NAME,new GalaxyTutorialStepStartPanelProperties(this.getTutorialCopyText(),null,onCloseStepStart));
      }
      
      private function onCloseStart() : void
      {
         layoutManager.hidePanel(GalaxyTutorialGuidePanel.NAME);
         showQuestDetail();
      }
      
      override public function initButtonsOnCloseStart() : void
      {
         super.initButtonsOnCloseStart();
         actionPanel.panel.btn_research.enableButton = true;
      }
      
      override public function getTutorialCopyText(param1:int = 1) : String
      {
         return getQuestStarterText(14);
      }
      
      private function onCloseQuest() : void
      {
         if(missionConditionFinished)
         {
            return;
         }
         this.initButtonsOnCloseStart();
         layoutManager.showPanel(GalaxyTutorialGuidePanel.NAME);
         layoutManager.hidePanel(GalaxyTutorialStepStartPanel.NAME);
         layoutManager.tutorialLayoutElementsManager.addTutorialArrow(actionPanel.panel.btn_research,TutorialArrowMirrowEnum.Use);
         layoutManager.tutorialLayoutElementsManager.spotOnElement(actionPanel.panel.btn_research);
         actionPanel.panel.btn_research.toolTipText = Constants_XML_Ids.BOTTOMHUD_TT_RESEARCHMENU;
      }
      
      private function onOpenReserach() : void
      {
         if(GalaxyModel.researchData.inProgress)
         {
            this.onStartResearch();
         }
         else
         {
            this.processResearchShop();
         }
      }
      
      private function processResearchShop() : void
      {
         var _loc1_:ResearchItem = null;
         if(missionConditionFinished)
         {
            return;
         }
         layoutManager.showPanel(GalaxyTutorialGuidePanel.NAME);
         var _loc2_:int = 0;
         while(_loc2_ < GalaxyResearchWOListComponent.ITEMSPERPAGE)
         {
            _loc1_ = this.researchPanel.researchList.list["v" + _loc2_] as ResearchItem;
            if(_loc1_.wodId == this.toCreateElementWodId)
            {
               layoutManager.tutorialLayoutElementsManager.addTutorialArrow(_loc1_,TutorialArrowMirrowEnum.Use,TutorialArrowFlipEnum.DontUse,-45,35,TutorialArrowUseBoundsEnum.DontUse);
               layoutManager.tutorialLayoutElementsManager.spotOnElement(_loc1_,1);
               return;
            }
            _loc2_++;
         }
      }
      
      private function onSelectBuilding() : void
      {
         layoutManager.showPanel(GalaxyTutorialGuidePanel.NAME);
      }
      
      private function onStartResearch() : void
      {
         _missionConditionFinished = true;
         actionPanel.panel.btn_research.enableButton = false;
         actionPanel.panel.btn_research.toolTipText = Constants_XML_Ids.TUTORIAL_TT_FOLLOW_INSTRUCTIONS;
         this.researchPanel.panel.progress.btn_cancel.enableButton = false;
         layoutManager.hidePanel(GalaxyTutorialGuidePanel.NAME);
         layoutManager.tutorialLayoutElementsManager.removeHighlight();
         layoutManager.tutorialLayoutElementsManager.removeTutorialArrow();
      }
      
      private function onCompleteResearch() : void
      {
         layoutManager.hidePanel(GalaxyResearchPanel.NAME);
         showArrorOnFirstQuest();
         layoutManager.tutorialLayoutElementsManager.removeHighlight();
      }
      
      override public function get substepPanelPosY() : int
      {
         return 180;
      }
      
      override public function get toCreateElementWodId() : int
      {
         return BUILDING_WOD_ID;
      }
      
      private function get researchPanel() : GalaxyResearchPanel
      {
         return layoutManager.getPanel(GalaxyResearchPanel.NAME) as GalaxyResearchPanel;
      }
   }
}

