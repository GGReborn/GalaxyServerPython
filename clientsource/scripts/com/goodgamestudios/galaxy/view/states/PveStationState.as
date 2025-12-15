package com.goodgamestudios.galaxy.view.states
{
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.GalaxyDialogHandler;
   import com.goodgamestudios.galaxy.view.panels.GalaxyBlendPanel;
   import com.goodgamestudios.galaxy.view.panels.GalaxyChatPanel;
   import com.goodgamestudios.galaxy.view.panels.GalaxyOptionPanel;
   import com.goodgamestudios.galaxy.view.panels.GalaxyPremiumPanel;
   import com.goodgamestudios.galaxy.view.panels.GalaxyUserStatePanel;
   import com.goodgamestudios.galaxy.view.panels.battle.GalaxyEnemyStatePanel;
   import com.goodgamestudios.galaxy.view.panels.battle.GalaxyScoutPanel;
   import com.goodgamestudios.galaxy.view.panels.booster.GalaxyBoosterPanel;
   import com.goodgamestudios.galaxy.view.panels.quest.GalaxyQuestPanel;
   import com.goodgamestudios.galaxy.view.screens.GalaxyIsoScreen;
   
   public class PveStationState extends GalaxyLayoutState
   {
      
      public function PveStationState()
      {
         super();
      }
      
      public static function onTutorial() : void
      {
         GalaxyModel.tutorialData.currentStep.processUserInteraction(onTutorial);
      }
      
      override public function executeState() : void
      {
         super.executeState();
         GalaxyDialogHandler.getInstance().blockDialogs = true;
         if(!layoutManager.isoScreen || layoutManager.isoScreen && !layoutManager.isoScreen.isVisible())
         {
            layoutManager.showScreen(GalaxyIsoScreen.NAME);
         }
         layoutManager.showPanel(GalaxyOptionPanel.NAME);
         layoutManager.showPanel(GalaxyUserStatePanel.NAME);
         layoutManager.showPanel(GalaxyChatPanel.NAME);
         layoutManager.showPanel(GalaxyPremiumPanel.NAME);
         layoutManager.showPanel(GalaxyScoutPanel.NAME);
         layoutManager.showPanel(GalaxyEnemyStatePanel.NAME);
         layoutManager.hidePanel(GalaxyBoosterPanel.NAME);
         layoutManager.showPanel(GalaxyBlendPanel.NAME);
         layoutManager.showPanel(GalaxyQuestPanel.NAME);
         if(GalaxyModel.tutorialData.active)
         {
            layoutManager.hidePanel(GalaxyOptionPanel.NAME);
            layoutManager.hidePanel(GalaxyChatPanel.NAME);
            onTutorial();
         }
      }
   }
}

