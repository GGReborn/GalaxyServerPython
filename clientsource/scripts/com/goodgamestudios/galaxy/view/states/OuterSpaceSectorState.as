package com.goodgamestudios.galaxy.view.states
{
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.GalaxyDialogHandler;
   import com.goodgamestudios.galaxy.view.panels.GalaxyActionPanel;
   import com.goodgamestudios.galaxy.view.panels.GalaxyBlendPanel;
   import com.goodgamestudios.galaxy.view.panels.GalaxyChatPanel;
   import com.goodgamestudios.galaxy.view.panels.GalaxyOptionPanel;
   import com.goodgamestudios.galaxy.view.panels.GalaxyPremiumPanel;
   import com.goodgamestudios.galaxy.view.panels.GalaxyUserStatePanel;
   import com.goodgamestudios.galaxy.view.panels.booster.GalaxyBoosterPanel;
   import com.goodgamestudios.galaxy.view.panels.outerspace.GalaxyOuterSpaceMenuPanel;
   import com.goodgamestudios.galaxy.view.screens.GalaxyIsoScreen;
   import com.goodgamestudios.galaxy.view.screens.GalaxyOuterSpaceSectorScreen;
   
   public class OuterSpaceSectorState extends GalaxyLayoutState
   {
      
      public function OuterSpaceSectorState()
      {
         super();
      }
      
      override public function executeState() : void
      {
         super.executeState();
         layoutManager.hideScreen(GalaxyIsoScreen.NAME);
         layoutManager.showPanel(GalaxyActionPanel.NAME);
         if(!layoutManager.outerSpaceSectorScreen || layoutManager.outerSpaceSectorScreen && !layoutManager.outerSpaceSectorScreen.isVisible())
         {
            layoutManager.showScreen(GalaxyOuterSpaceSectorScreen.NAME);
         }
         layoutManager.showPanel(GalaxyOptionPanel.NAME);
         layoutManager.showPanel(GalaxyChatPanel.NAME);
         layoutManager.showPanel(GalaxyUserStatePanel.NAME);
         layoutManager.showPanel(GalaxyPremiumPanel.NAME);
         layoutManager.showPanel(GalaxyBoosterPanel.NAME);
         layoutManager.showPanel(GalaxyBlendPanel.NAME);
         GalaxyDialogHandler.getInstance().blockDialogs = true;
         if(!GalaxyModel.tutorialData.active)
         {
            layoutManager.showPanel(GalaxyOuterSpaceMenuPanel.NAME);
         }
      }
   }
}

