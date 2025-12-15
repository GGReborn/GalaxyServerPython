package com.goodgamestudios.galaxy.model.components.tutorial.steps
{
   import com.goodgamestudios.galaxy.constants.Constants_LayoutStates;
   import com.goodgamestudios.galaxy.controller.serverCommands.account.LPFCommand;
   import com.goodgamestudios.galaxy.controller.serverCommands.account.LPSCommand;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.GalaxyDialogHandler;
   import com.goodgamestudios.galaxy.view.dialogs.levelup.GalaxyLevelUpDialog;
   import com.goodgamestudios.galaxy.view.dialogs.tutorial.GalaxyTutorialSetFactionDialog;
   import com.goodgamestudios.galaxy.view.dialogs.tutorial.GalaxyTutorialSetNamesDialog;
   import com.goodgamestudios.galaxy.view.panels.GalaxyActionPanel;
   import com.goodgamestudios.galaxy.view.tutorial.GalaxyTutorialGuidePanel;
   import com.goodgamestudios.galaxy.view.tutorial.GalaxyTutorialStepStartPanel;
   import com.goodgamestudios.galaxy.view.tutorial.properties.GalaxyTutorialStepStartPanelProperties;
   import flash.display.MovieClip;
   
   public class SelectNameStationNameAndFactionTutorialStep extends AbstractTutorialStep
   {
      
      public static const CLOSE_LEVEL_UP:String = "CLOSE_LEVEL_UP";
      
      public static const CLOSE_START:String = "CLOSE_START";
      
      public static const SELECT_FACTION:String = "SELECT_FACTION";
      
      public static const SELECT_NAME:String = "SELECT_NAME";
      
      public function SelectNameStationNameAndFactionTutorialStep()
      {
         super();
      }
      
      override protected function intSubSteps() : void
      {
         super.intSubSteps();
         setSubStep(CLOSE_LEVEL_UP,GalaxyLevelUpDialog.onTutorialHide,this.onCloseLevelUp,false);
         setSubStep(CLOSE_START,this.onCloseStepStart,this.onCloseStart,false);
         setSubStep(SELECT_FACTION,LPFCommand.onSetFaction,this.onSetFaction,false);
         setSubStep(SELECT_NAME,LPSCommand.onSetStationName,this.onSetStationName,false);
      }
      
      override public function setQuestCharacter(param1:MovieClip) : MovieClip
      {
         return super.setTipCharacter(param1);
      }
      
      override protected function onStart() : void
      {
         super.onStart();
         initButtons();
         layoutManager.hideAllPanels();
         layoutManager.hideDialog(GalaxyTutorialSetFactionDialog);
         layoutManager.lockScreens();
         layoutManager.tutorialLayoutElementsManager.removeTutorialArrow();
         if(!GalaxyDialogHandler.getInstance().isDialogRegistered(GalaxyLevelUpDialog.NAME) && (!layoutManager.getDialog(GalaxyLevelUpDialog) || layoutManager.getDialog(GalaxyLevelUpDialog) && !layoutManager.getDialog(GalaxyLevelUpDialog).isVisible()))
         {
            this.onCloseStart();
         }
      }
      
      private function onCloseLevelUp() : void
      {
         layoutManager.hidePanel(GalaxyActionPanel.NAME);
         layoutManager.hideDialog(GalaxyTutorialSetFactionDialog);
         layoutManager.showPanel(GalaxyTutorialStepStartPanel.NAME,new GalaxyTutorialStepStartPanelProperties(getTutorialCopyText(),null,this.onCloseStepStart));
      }
      
      override protected function onCloseStepStart() : void
      {
         processUserInteraction(this.onCloseStepStart);
      }
      
      private function onCloseStart() : void
      {
         layoutManager.hidePanel(GalaxyActionPanel.NAME);
         layoutManager.hidePanel(GalaxyTutorialGuidePanel.NAME);
         layoutManager.hideDialog(GalaxyTutorialSetFactionDialog);
         if(GalaxyModel.ownerData.getOwnInfoVO().factionId > 0)
         {
            this.onSetFaction();
         }
         else
         {
            layoutManager.showDialog(GalaxyTutorialSetFactionDialog.NAME);
         }
      }
      
      private function onSetFaction() : void
      {
         layoutManager.showDialog(GalaxyTutorialSetNamesDialog.NAME);
         layoutManager.hidePanel(GalaxyTutorialGuidePanel.NAME);
      }
      
      private function onSetStationName() : void
      {
         layoutManager.state = Constants_LayoutStates.STATE_USER_STATION;
         layoutManager.unlockScreens();
         saveStep();
      }
   }
}

