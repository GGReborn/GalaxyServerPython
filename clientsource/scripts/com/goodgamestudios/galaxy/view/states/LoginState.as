package com.goodgamestudios.galaxy.view.states
{
   import com.goodgamestudios.galaxy.model.components.GalaxyDialogHandler;
   import com.goodgamestudios.galaxy.view.panels.login.GalaxyLoginPanel;
   
   public class LoginState extends GalaxyLayoutState
   {
      
      public function LoginState()
      {
         super();
      }
      
      override public function executeState() : void
      {
         super.executeState();
         layoutManager.hidePanel(GalaxyLoginPanel.NAME);
         layoutManager.onEndProgressbar();
         layoutManager.hideAllPanels();
         layoutManager.hideAllScreens();
         layoutManager.showBackgroundLayer();
         layoutManager.showPanel(GalaxyLoginPanel.NAME);
         layoutManager.showServerAndClientVersion();
         GalaxyDialogHandler.getInstance().blockDialogs = false;
      }
   }
}

