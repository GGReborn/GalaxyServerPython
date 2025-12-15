package com.goodgamestudios.galaxy.controller.clientCommands.data
{
   import com.goodgamestudios.commanding.SimpleCommand;
   import com.goodgamestudios.galaxy.controller.commandVO.account.C2SForceStartupDataVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   
   public class GalaxyRequestStartupDataCommand extends SimpleCommand
   {
      
      public function GalaxyRequestStartupDataCommand()
      {
         super();
      }
      
      override public function execute(param1:Object = null) : void
      {
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SForceStartupDataVO());
      }
   }
}

