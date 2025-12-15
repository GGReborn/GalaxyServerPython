package com.goodgamestudios.galaxy.controller.serverCommands.account
{
   import com.goodgamestudios.basic.constants.CommonGameStates;
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.basic.controller.BasicController;
   import com.goodgamestudios.basic.controller.BasicSmartfoxConstants;
   import com.goodgamestudios.basic.view.BasicLayoutManager;
   import com.goodgamestudios.commanding.CommandController;
   import com.goodgamestudios.externalLogging.ExternalLog;
   import com.goodgamestudios.externalLogging.LoggingConstants;
   import com.goodgamestudios.externalLogging.logObjects.VersionErrorLO;
   import com.goodgamestudios.galaxy.constants.shared.ErrorCodes;
   import com.goodgamestudios.galaxy.controller.serverCommands.GalaxyCommand;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.dialogs.standard.GalaxyStandardOkDialog;
   import com.goodgamestudios.galaxy.view.dialogs.standard.properties.GalaxyStandardOkDialogProperties;
   
   public class VCKCommand extends GalaxyCommand
   {
      
      public function VCKCommand()
      {
         super();
      }
      
      override protected function get cmdId() : String
      {
         return BasicSmartfoxConstants.S2C_VERSION_CHECK;
      }
      
      override public function executeCommand(param1:int, param2:Array) : Boolean
      {
         var _loc3_:String = null;
         var _loc4_:String = null;
         var _loc5_:String = null;
         var _loc6_:String = null;
         if(Boolean(param2) && param2.length > 0)
         {
            env.buildNumberServer = param2.shift();
         }
         switch(param1)
         {
            case ErrorCodes.ALL_OK:
               CommandController.instance.executeCommand(BasicController.COMMAND_USERTUNNEL_STATE,CommonGameStates.VERSION_CHECK_CONFIRMED);
               layoutManager.showServerAndClientVersion();
               if(layoutManager.currentState == BasicLayoutManager.STATE_LOGIN)
               {
                  layoutManager.backgroundComponent.showVersion();
                  return true;
               }
               if(env.accessKey != "" || env.pln != "" && env.sig != "")
               {
                  CommandController.instance.executeCommand(BasicController.COMMAND_LOGIN);
               }
               else
               {
                  layoutManager.onEndProgressbar();
                  _loc4_ = GalaxyModel.localData.readLoginDataUsername();
                  _loc5_ = GalaxyModel.localData.readLoginDataEmail();
                  _loc6_ = GalaxyModel.localData.readLoginDataPass();
                  if(Boolean(_loc4_) && _loc4_ != "")
                  {
                     _loc3_ = _loc4_;
                  }
                  else
                  {
                     _loc3_ = _loc5_;
                  }
                  if(!GalaxyModel.smartfoxClient.userForcedDisconnect && (_loc3_ != null && _loc3_ != "") && (_loc6_ != null && _loc6_ != ""))
                  {
                     GalaxyModel.smartfoxClient.userForcedDisconnect = false;
                     GalaxyModel.userData.loginName = _loc3_;
                     GalaxyModel.userData.loginPwd = _loc6_;
                     GalaxyModel.userData.email = _loc5_;
                     CommandController.instance.executeCommand(BasicController.COMMAND_LOGIN);
                  }
                  else
                  {
                     layoutManager.state = BasicLayoutManager.STATE_LOGIN;
                  }
               }
               return true;
               break;
            case ErrorCodes.GENERAL_ERROR:
               ExternalLog.logger.log(new VersionErrorLO(LoggingConstants.OLD_CLIENT_VERSION_ERROR,env.buildNumberServer,env.versionText,env.cdnSubDomain));
               layoutManager.showDialog(GalaxyStandardOkDialog.NAME,new GalaxyStandardOkDialogProperties(GenericTextIds.ERROR_VERSIONCHECK,GenericTextIds.ERROR_VERSIONCHECK_ERRCODE_1));
               break;
            default:
               showErrorDialog(param1,param2);
         }
         return false;
      }
   }
}

