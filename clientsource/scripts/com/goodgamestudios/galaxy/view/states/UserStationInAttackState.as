package com.goodgamestudios.galaxy.view.states
{
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.GalaxyDialogHandler;
   import com.goodgamestudios.galaxy.view.panels.GalaxyChatPanel;
   import com.goodgamestudios.galaxy.view.panels.GalaxyOptionPanel;
   import com.goodgamestudios.galaxy.view.panels.GalaxyPremiumPanel;
   import com.goodgamestudios.galaxy.view.panels.GalaxyRessourcePanel;
   import com.goodgamestudios.galaxy.view.panels.GalaxyUserStatePanel;
   import com.goodgamestudios.galaxy.view.panels.battle.GalaxyBattleDefenderRewardPanel;
   import com.goodgamestudios.galaxy.view.panels.battle.GalaxyEnemyStatePanel;
   import com.goodgamestudios.galaxy.view.panels.booster.GalaxyBoosterPanel;
   import com.goodgamestudios.galaxy.view.screens.GalaxyIsoScreen;
   import com.goodgamestudios.galaxy.world.GalaxyIsoWorld;
   
   public class UserStationInAttackState extends GalaxyLayoutState
   {
      
      public function UserStationInAttackState()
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
         GalaxyDialogHandler.getInstance().blockDialogs = true;
         GalaxyModel.movingData.destroy();
         GalaxyModel.movingData.destroySpaceMovings();
         layoutManager.isoScreen.isoWorld.mouse.removeIDragObject();
         layoutManager.isoScreen.isoWorld.changeWorldState(GalaxyIsoWorld.WORLDSTATE_RUN);
         layoutManager.showPanel(GalaxyOptionPanel.NAME);
         layoutManager.hidePanel(GalaxyRessourcePanel.NAME);
         layoutManager.showPanel(GalaxyChatPanel.NAME);
         layoutManager.hidePanel(GalaxyBoosterPanel.NAME);
         layoutManager.showPanel(GalaxyUserStatePanel.NAME);
         layoutManager.showPanel(GalaxyPremiumPanel.NAME);
         layoutManager.showPanel(GalaxyEnemyStatePanel.NAME);
         layoutManager.showPanel(GalaxyBattleDefenderRewardPanel.NAME);
      }
   }
}

