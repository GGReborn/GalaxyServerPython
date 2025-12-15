package com.goodgamestudios.galaxy.model.components.tutorial.steps
{
   import com.goodgamestudios.galaxy.view.dialogs.quest.GalaxyQuestDetailsDialog;
   import com.goodgamestudios.galaxy.view.tutorial.GalaxyTutorialStepStartPanel;
   import flash.display.MovieClip;
   
   public class OpenQuestMenuTutorialStep extends AbstractTutorialStep
   {
      
      public static const OPEN_QUEST:String = "OPEN_QUEST";
      
      public static const CLOSE_QUEST:String = "CLOSE_QUEST";
      
      public function OpenQuestMenuTutorialStep()
      {
         super();
      }
      
      override public function init() : void
      {
         super.init();
         startThisStep();
      }
      
      override protected function intSubSteps() : void
      {
         super.intSubSteps();
         setSubStep(OPEN_QUEST,questPanel.onTutorialOpenQuest,null,false);
         setSubStep(CLOSE_QUEST,GalaxyQuestDetailsDialog.onTutorialHide,this.onCloseQuest,false);
      }
      
      override public function setQuestCharacter(param1:MovieClip) : MovieClip
      {
         return super.setTipCharacter(param1);
      }
      
      override protected function onStart() : void
      {
         super.onStart();
         initButtons();
         this.initButtonsOnCloseStart();
         questPanel.show();
         showArrorOnFirstQuest();
         showHighliteOnFirstQuest();
      }
      
      override public function initButtonsOnCloseStart() : void
      {
         super.initButtonsOnCloseStart();
      }
      
      private function onCloseQuest() : void
      {
         layoutManager.hidePanel(GalaxyTutorialStepStartPanel.NAME);
         this.saveStep();
      }
      
      override public function saveStep() : void
      {
         layoutManager.tutorialLayoutElementsManager.removeTutorialArrow();
         super.saveStep();
      }
   }
}

