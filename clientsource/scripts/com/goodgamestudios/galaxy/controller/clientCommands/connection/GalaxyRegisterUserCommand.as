package com.goodgamestudios.galaxy.controller.clientCommands.connection
{
   import com.goodgamestudios.basic.EnvGlobalsHandler;
   import com.goodgamestudios.basic.IEnvironmentGlobals;
   import com.goodgamestudios.basic.controller.BasicController;
   import com.goodgamestudios.basic.tracking.BasicTrackingStringComposer;
   import com.goodgamestudios.commanding.SimpleCommand;
   import com.goodgamestudios.galaxy.controller.commandVO.account.C2SRegisterWithNameVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.language.countryMapper.GGSCountryController;
   import com.goodgamestudios.misc.ValueCollection;
   
   public class GalaxyRegisterUserCommand extends SimpleCommand
   {
      
      public function GalaxyRegisterUserCommand()
      {
         super();
      }
      
      override public function execute(param1:Object = null) : void
      {
         var _loc2_:ValueCollection = param1 as ValueCollection;
         var _loc3_:String = _loc2_.currStringValue;
         var _loc4_:String = _loc2_.currStringValue;
         var _loc5_:String = _loc2_.currStringValue;
         var _loc6_:C2SRegisterWithNameVO = new C2SRegisterWithNameVO(_loc3_,_loc4_,_loc5_,this.env.referrer,GGSCountryController.instance.currentCountry.ggsLanguageCode,int(this.env.distributorId),GalaxyModel.smartfoxClient.connectionTime,GalaxyModel.smartfoxClient.roundTripTime,this.env.accountId,BasicTrackingStringComposer.composeVarDataForRegistration(_loc4_,this.env.referrer),this.env.campainVars.aid,this.env.campainVars.lp,this.env.campainVars.creative,this.env.campainVars.partnerId);
         BasicController.getInstance().sendServerMessageVOAndWait(_loc6_);
         GalaxyModel.localData.saveCountryData(GGSCountryController.instance.currentCountry.ggsCountryCode);
         GalaxyModel.userData.loginPwd = _loc5_;
      }
      
      private function get env() : IEnvironmentGlobals
      {
         return EnvGlobalsHandler.globals;
      }
   }
}

