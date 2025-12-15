package com.goodgamestudios.galaxy.controller.clientCommands
{
   import com.goodgamestudios.basic.view.BasicProperties;
   import com.goodgamestudios.commanding.SimpleCommand;
   import com.goodgamestudios.galaxy.controller.commandVO.outerspace.C2SJoinStationVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   
   public class GalaxyJoinStationAndShowPanel extends SimpleCommand
   {
      
      private var panelName:String;
      
      private var dialogProperties:BasicProperties = null;
      
      public function GalaxyJoinStationAndShowPanel()
      {
         super();
      }
      
      override public function execute(param1:Object = null) : void
      {
         this.layoutManager.layoutSignal.addOnce(this.onStationLayout);
         var _loc2_:int = int(param1[0]);
         this.panelName = param1[1];
         if(param1[2])
         {
            this.dialogProperties = param1[2];
         }
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SJoinStationVO(_loc2_));
         this.layoutManager.ingameUIComponentManager.hideAllIngameUIComponents();
      }
      
      private function onStationLayout(param1:int) : void
      {
         this.layoutManager.showPanel(this.panelName,this.dialogProperties);
      }
      
      private function get layoutManager() : GalaxyLayoutManager
      {
         return GalaxyLayoutManager.getInstance();
      }
   }
}

