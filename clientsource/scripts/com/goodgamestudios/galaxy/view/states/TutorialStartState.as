package com.goodgamestudios.galaxy.view.states
{
   import com.goodgamestudios.galaxy.view.screens.GalaxyIsoScreen;
   
   public class TutorialStartState extends GalaxyLayoutState
   {
      
      public function TutorialStartState()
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
      }
   }
}

