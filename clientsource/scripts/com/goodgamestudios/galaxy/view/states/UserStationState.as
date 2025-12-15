package com.goodgamestudios.galaxy.view.states
{
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.GalaxyDialogHandler;
   import com.goodgamestudios.galaxy.view.panels.GalaxyActionPanel;
   import com.goodgamestudios.galaxy.view.panels.GalaxyBlendPanel;
   import com.goodgamestudios.galaxy.view.panels.GalaxyChatPanel;
   import com.goodgamestudios.galaxy.view.panels.GalaxyOptionPanel;
   import com.goodgamestudios.galaxy.view.panels.GalaxyPremiumPanel;
   import com.goodgamestudios.galaxy.view.panels.GalaxyRessourcePanel;
   import com.goodgamestudios.galaxy.view.panels.GalaxyUserStatePanel;
   import com.goodgamestudios.galaxy.view.panels.GalaxyVerificationPanel;
   import com.goodgamestudios.galaxy.view.panels.battle.GalaxyEnemyStatePanel;
   import com.goodgamestudios.galaxy.view.panels.booster.GalaxyBoosterPanel;
   import com.goodgamestudios.galaxy.view.panels.buildinglist.GalaxyBuildingListPanel;
   import com.goodgamestudios.galaxy.view.panels.deco.GalaxyDecoShopPanel;
   import com.goodgamestudios.galaxy.view.panels.quest.GalaxyQuestPanel;
   import com.goodgamestudios.galaxy.view.panels.session.GalaxyOnlineTimeRewardButtonPanel;
   import com.goodgamestudios.galaxy.view.screens.GalaxyIsoScreen;
   
   public class UserStationState extends GalaxyLayoutState
   {
      
      public function UserStationState()
      {
         super();
      }
      
      override public function executeState() : void
      {
         super.executeState();
         if(!layoutManager.isoScreen || layoutManager.isoScreen && !layoutManager.isoScreen.isVisible())
         {
            layoutManager.showScreen(GalaxyIsoScreen.NAME);
         }
         layoutManager.showPanel(GalaxyOptionPanel.NAME);
         layoutManager.showPanel(GalaxyBuildingListPanel.NAME);
         layoutManager.showPanel(GalaxyChatPanel.NAME);
         layoutManager.showPanel(GalaxyRessourcePanel.NAME);
         layoutManager.showPanel(GalaxyUserStatePanel.NAME);
         layoutManager.showPanel(GalaxyPremiumPanel.NAME);
         layoutManager.showPanel(GalaxyBoosterPanel.NAME);
         layoutManager.showPanel(GalaxyBlendPanel.NAME);
         if(!GalaxyModel.userData.hasValidatedEmail && !GalaxyModel.tutorialData.active)
         {
            layoutManager.showPanel(GalaxyVerificationPanel.NAME);
         }
         if(GalaxyModel.battleData.attackerData.battleInStation)
         {
            layoutManager.showPanel(GalaxyEnemyStatePanel.NAME);
         }
         else
         {
            layoutManager.showPanel(GalaxyActionPanel.NAME);
            layoutManager.showPanel(GalaxyQuestPanel.NAME);
         }
         if(Boolean(GalaxyModel.sessionData.currentOnlineTimeReward) && !GalaxyModel.tutorialData.active)
         {
            layoutManager.showPanel(GalaxyOnlineTimeRewardButtonPanel.NAME);
         }
         GalaxyModel.ingameEventData.showEventPanels();
         if(GalaxyModel.tutorialData.active)
         {
            layoutManager.hidePanel(GalaxyOptionPanel.NAME);
            layoutManager.hidePanel(GalaxyBuildingListPanel.NAME);
            layoutManager.hidePanel(GalaxyChatPanel.NAME);
         }
         GalaxyDialogHandler.getInstance().blockDialogs = false;
      }
      
      override public function executeStateButKeepOldLayout() : void
      {
         super.executeStateButKeepOldLayout();
         layoutManager.hidePanel(GalaxyDecoShopPanel.NAME);
         layoutManager.showPanel(GalaxyActionPanel.NAME);
         GalaxyDialogHandler.getInstance().blockDialogs = false;
      }
   }
}

