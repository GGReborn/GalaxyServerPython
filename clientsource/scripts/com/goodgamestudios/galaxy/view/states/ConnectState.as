package com.goodgamestudios.galaxy.view.states
{
   public class ConnectState extends GalaxyLayoutState
   {
      
      public function ConnectState()
      {
         super();
      }
      
      override public function executeState() : void
      {
         super.executeState();
         layoutManager.hideAllDialogs();
         layoutManager.hideAllPanels();
         layoutManager.hideAllScreens();
         layoutManager.showBackgroundLayer();
      }
   }
}

