package com.goodgamestudios.galaxy.controller.clientCommands
{
   import com.goodgamestudios.commanding.SimpleCommand;
   import com.goodgamestudios.galaxy.controller.commandVO.outerspace.C2SJoinStationVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   
   public class GalaxyJoinStationCommand extends SimpleCommand
   {
      
      public function GalaxyJoinStationCommand()
      {
         super();
      }
      
      override public function execute(param1:Object = null) : void
      {
         var _loc2_:int = int(param1[0]);
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SJoinStationVO(_loc2_));
         this.layoutManager.ingameUIComponentManager.hideAllIngameUIComponents();
      }
      
      private function get layoutManager() : GalaxyLayoutManager
      {
         return GalaxyLayoutManager.getInstance();
      }
   }
}

