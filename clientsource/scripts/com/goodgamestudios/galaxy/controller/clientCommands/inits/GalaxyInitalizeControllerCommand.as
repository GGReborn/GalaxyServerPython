package com.goodgamestudios.galaxy.controller.clientCommands.inits
{
   import com.goodgamestudios.basic.EnvGlobalsHandler;
   import com.goodgamestudios.basic.IEnvironmentGlobals;
   import com.goodgamestudios.basic.controller.BasicController;
   import com.goodgamestudios.basic.controller.clientCommands.BasicInitalizeControllerCommand;
   import com.goodgamestudios.basic.model.BasicModel;
   import com.goodgamestudios.basic.model.vo.InstanceVO;
   import com.goodgamestudios.basic.view.BasicLayoutManager;
   import com.goodgamestudios.commanding.CommandController;
   import com.goodgamestudios.galaxy.controller.GalaxySoundController;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyWorldSelectionDialog;
   
   public class GalaxyInitalizeControllerCommand extends BasicInitalizeControllerCommand
   {
      
      public function GalaxyInitalizeControllerCommand()
      {
         super();
      }
      
      override public function execute(param1:Object = null) : void
      {
         var _loc2_:int = 0;
         var _loc3_:InstanceVO = null;
         super.execute();
         BasicController.getInstance().soundController = new GalaxySoundController();
         BasicController.getInstance().soundController.initialize();
         if(Boolean(this.env.isTest) || Boolean(this.env.isLocal))
         {
            if(GalaxyModel.smartfoxClient.userForcedDisconnect)
            {
               this.initLoginState();
            }
            else
            {
               this.layoutManager.showDialog(GalaxyWorldSelectionDialog.NAME);
            }
         }
         else if(BasicModel.instanceProxy.hasOnlyOneInstanceInWorld || Boolean(this.env.forceInstanceConnect))
         {
            this.connectToInstance(BasicModel.instanceProxy.selectedInstanceVO);
         }
         else if(GalaxyModel.smartfoxClient.userForcedDisconnect)
         {
            this.initLoginState();
         }
         else if(Boolean(this.env.useAutoLogin) && BasicModel.localData.hasInstanceId)
         {
            _loc2_ = BasicModel.localData.readInstanceId();
            _loc3_ = BasicModel.instanceProxy.getInstanceVOByID(_loc2_);
            this.connectToInstance(_loc3_);
         }
         else
         {
            this.connectToInstance(BasicModel.instanceProxy.selectedInstanceVO);
            this.layoutManager.state = BasicLayoutManager.STATE_LOGIN;
         }
         this.layoutManager.onStartProgressbar();
      }
      
      private function initLoginState() : void
      {
         this.layoutManager.state = BasicLayoutManager.STATE_LOGIN;
         this.connectToInstance(BasicModel.instanceProxy.selectedInstanceVO);
      }
      
      private function connectToInstance(param1:InstanceVO) : void
      {
         CommandController.instance.executeCommand(BasicController.COMMAND_CONNECT_TO_INSTANCEVO,param1);
      }
      
      private function get env() : IEnvironmentGlobals
      {
         return EnvGlobalsHandler.globals;
      }
      
      private function get layoutManager() : GalaxyLayoutManager
      {
         return GalaxyLayoutManager.getInstance();
      }
   }
}

