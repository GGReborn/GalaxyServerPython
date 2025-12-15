package com.goodgamestudios.galaxy.controller.clientCommands.connection
{
   import com.goodgamestudios.basic.controller.clientCommands.BasicConnectionFailedCommand;
   import com.goodgamestudios.basic.view.BasicLayoutManager;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   
   public class GalaxyConnectionFailedCommand extends BasicConnectionFailedCommand
   {
      
      public function GalaxyConnectionFailedCommand()
      {
         super();
      }
      
      override public function execute(param1:Object = null) : void
      {
         if(this.layoutManager.currentState == BasicLayoutManager.STATE_LOGIN)
         {
            GalaxyModel.smartfoxClient.onNoConnectionSignal.signal();
            return;
         }
         super.execute(param1);
         this.layoutManager.backgroundComponent.hideProgressBar();
      }
      
      private function get layoutManager() : GalaxyLayoutManager
      {
         return GalaxyLayoutManager.getInstance();
      }
   }
}

