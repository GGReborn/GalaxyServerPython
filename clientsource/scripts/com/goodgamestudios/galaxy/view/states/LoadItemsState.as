package com.goodgamestudios.galaxy.view.states
{
   public class LoadItemsState extends GalaxyLayoutState
   {
      
      public function LoadItemsState()
      {
         super();
      }
      
      override public function executeState() : void
      {
         super.executeState();
         layoutManager.hideAllDialogs();
         layoutManager.hideAllPanels();
         layoutManager.showBackgroundLayer();
         layoutManager.backgroundComponent.showProgressBar();
      }
   }
}

