package com.goodgamestudios.galaxy.controller.serverCommands.account
{
   import com.goodgamestudios.basic.constants.CommonGameStates;
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.basic.controller.BasicController;
   import com.goodgamestudios.basic.controller.clientCommands.BasicUsertunnelStateCommand;
   import com.goodgamestudios.basic.model.components.BasicSocialData;
   import com.goodgamestudios.basic.view.BasicLayoutManager;
   import com.goodgamestudios.commanding.CommandController;
   import com.goodgamestudios.galaxy.constants.Constants_CliendCommands;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   import com.goodgamestudios.galaxy.constants.shared.ErrorCodes;
   import com.goodgamestudios.galaxy.controller.serverCommands.GalaxyCommand;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.GalaxyDialogHandler;
   import com.goodgamestudios.galaxy.view.dialogs.standard.GalaxyStandardOkDialog;
   import com.goodgamestudios.galaxy.view.dialogs.standard.properties.GalaxyStandardOkDialogProperties;
   import com.goodgamestudios.galaxy.view.panels.login.GalaxyLoginPanel;
   import com.goodgamestudios.language.countryMapper.GGSCountryController;
   import com.goodgamestudios.tracking.FirstInstanceTrackingEvent;
   import com.goodgamestudios.tracking.TrackingCache;
   
   public class LLICommand extends GalaxyCommand
   {
      
      public function LLICommand()
      {
         super();
      }
      
      override protected function get cmdId() : String
      {
         return Constants_SFCommands.S2C_LOGIN;
      }
      
      override public function executeCommand(param1:int, param2:Array) : Boolean
      {
         switch(param1)
         {
            case ErrorCodes.ALL_OK:
               this.onLoginSuccessfully();
               break;
            case ErrorCodes.PLAYER_NOT_FOUND:
            case ErrorCodes.INVALID_PASSWORD:
               this.onLoginFailed(GenericTextIds.LOGIN_WRONGLOGIN,param1);
               GalaxyModel.userData.loginErrorSignal.signal(param1);
               break;
            case ErrorCodes.IS_BANNED:
               this.onLoginFailed(GenericTextIds.LOGIN_BANNED,param1);
               GalaxyModel.userData.loginErrorSignal.signal(param1);
               break;
            default:
               showErrorDialog(param1,param2);
         }
         return false;
      }
      
      private function onLoginSuccessfully(param1:Object = null) : void
      {
         var _loc2_:FirstInstanceTrackingEvent = null;
         env.isFirstVisit = env.campainVars.isValid();
         GalaxyModel.localData.saveCountryData(GGSCountryController.instance.currentCountry.ggsCountryCode);
         CommandController.instance.executeCommand(BasicController.COMMAND_USERTUNNEL_STATE,CommonGameStates.GAME_JOINED);
         if(env.isFirstVisitOfGGS)
         {
            CommandController.instance.executeCommand(BasicController.COMMAND_USERTUNNEL_STATE,BasicUsertunnelStateCommand.INVALID_TRACKING);
         }
         if(!env.isFirstVisit)
         {
            _loc2_ = TrackingCache.getInstance().getEvent(FirstInstanceTrackingEvent.EVENT_ID) as FirstInstanceTrackingEvent;
            _loc2_.isFirstInstanceUser = false;
         }
         if(Boolean(layoutManager.getPanel(GalaxyLoginPanel.NAME)) && (layoutManager.getPanel(GalaxyLoginPanel.NAME).disp as GalaxyLogin).login.btn_checkData.isSelected)
         {
            GalaxyModel.localData.saveLoginData(GalaxyModel.userData.usernameOrEmail,GalaxyModel.userData.loginPwd,true);
         }
         layoutManager.backgroundComponent.startProgressBar();
         GalaxyDialogHandler.getInstance().blockDialogs = true;
         controller.onLoggedIn();
         CommandController.instance.executeCommand(Constants_CliendCommands.COMMAND_GALAXY_REQUEST_STARTUP_DATA);
      }
      
      private function onLoginFailed(param1:String, param2:int) : void
      {
         if(!env.loginIsKeyBased)
         {
            layoutManager.state = BasicLayoutManager.STATE_LOGIN;
         }
         else
         {
            GalaxyModel.socialData.callJS(BasicSocialData.EXTERNAL_TRIGGER_ERROR,[param2]);
         }
         if(GalaxyDialogHandler.getInstance().blockDialogs)
         {
            return;
         }
         GalaxyDialogHandler.getInstance().registerDialogs(GalaxyStandardOkDialog.NAME,new GalaxyStandardOkDialogProperties(GenericTextIds.ALERT_WATCHOUT,param1),true);
      }
   }
}

