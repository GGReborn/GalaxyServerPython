package com.goodgamestudios.galaxy.controller.clientCommands.connection
{
   import com.goodgamestudios.basic.controller.clientCommands.BasicJoinedRoomCommand;
   import com.goodgamestudios.basic.view.BasicLayoutManager;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   
   public class GalaxyJoinedRoomCommand extends BasicJoinedRoomCommand
   {
      
      public function GalaxyJoinedRoomCommand()
      {
         super();
      }
      
      override public function execute(param1:Object = null) : void
      {
         if(this.layoutManager.currentState == BasicLayoutManager.STATE_LOGIN)
         {
            GalaxyModel.smartfoxClient.onConnectionSignal.signal();
            super.execute(param1);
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

