package com.goodgamestudios.galaxy.controller.clientCommands.connection
{
   import com.goodgamestudios.basic.controller.clientCommands.BasicConnectionTimeoutCommand;
   import com.goodgamestudios.basic.view.BasicLayoutManager;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   
   public class GalaxyConnectionTimeoutCommand extends BasicConnectionTimeoutCommand
   {
      
      public function GalaxyConnectionTimeoutCommand()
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
      }
      
      private function get layoutManager() : GalaxyLayoutManager
      {
         return GalaxyLayoutManager.getInstance();
      }
   }
}

