package com.goodgamestudios.galaxy.controller.clientCommands.connection
{
   import com.goodgamestudios.basic.EnvGlobalsHandler;
   import com.goodgamestudios.basic.IEnvironmentGlobals;
   import com.goodgamestudios.basic.controller.BasicController;
   import com.goodgamestudios.commanding.SimpleCommand;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   import com.goodgamestudios.galaxy.controller.commandVO.account.C2SLoginVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.language.countryMapper.GGSCountryController;
   
   public class GalaxyLoginCommand extends SimpleCommand
   {
      
      public function GalaxyLoginCommand()
      {
         super();
      }
      
      override public function execute(param1:Object = null) : void
      {
         var _loc2_:C2SLoginVO = null;
         BasicController.getInstance().onLogIn();
         if(this.env.pln != "" && this.env.sig != "")
         {
            GalaxyModel.smartfoxClient.sendMessage(Constants_SFCommands.C2S_LOGIN_SOCIAL,[this.env.pln,this.env.sig,GalaxyModel.smartfoxClient.connectionTime,GalaxyModel.smartfoxClient.roundTripTime,this.env.referrer,this.env.networkId,this.env.accountId,this.env.suk]);
         }
         else
         {
            _loc2_ = new C2SLoginVO(GalaxyModel.userData.loginName,GalaxyModel.userData.loginPwd,GGSCountryController.instance.currentCountry.ggsCountryCode,this.env.distributorId,GalaxyModel.smartfoxClient.connectionTime,GalaxyModel.smartfoxClient.roundTripTime,this.env.accountId);
            BasicController.getInstance().sendCommandVOAndWait(_loc2_);
         }
      }
      
      private function get env() : IEnvironmentGlobals
      {
         return EnvGlobalsHandler.globals;
      }
   }
}

