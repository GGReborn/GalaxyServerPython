package com.goodgamestudios.galaxy.view.states
{
   import com.goodgamestudios.basic.EnvGlobalsHandler;
   import com.goodgamestudios.basic.IEnvironmentGlobals;
   import com.goodgamestudios.basic.controller.BasicController;
   import com.goodgamestudios.galaxy.model.components.GalaxyDialogHandler;
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   
   public class GalaxyLayoutState
   {
      
      public function GalaxyLayoutState()
      {
         super();
      }
      
      public function executeStateButKeepOldLayout() : void
      {
         GalaxyDialogHandler.getInstance().blockDialogs = true;
         this.layoutManager.hideAllConflictedPanels();
         this.layoutManager.onEndProgressbar();
         this.layoutManager.hideBackgroundLayer();
         this.layoutManager.ingameUIComponentManager.hideAllIngameUIComponents();
      }
      
      public function executeState() : void
      {
         GalaxyDialogHandler.getInstance().blockDialogs = true;
         this.hideViewComponents();
         this.layoutManager.onEndProgressbar();
         this.layoutManager.hideBackgroundLayer();
         this.layoutManager.ingameUIComponentManager.hideAllIngameUIComponents();
      }
      
      protected function hideViewComponents() : void
      {
         this.layoutManager.tooltipManager.hide();
         this.layoutManager.tooltipManager.hideAdvancedTooltip();
         this.layoutManager.hideAllDialogs();
         this.layoutManager.hideAllPanels();
      }
      
      protected function get env() : IEnvironmentGlobals
      {
         return EnvGlobalsHandler.globals;
      }
      
      protected function get controller() : BasicController
      {
         return BasicController.getInstance();
      }
      
      protected function get layoutManager() : GalaxyLayoutManager
      {
         return GalaxyLayoutManager.getInstance();
      }
   }
}

