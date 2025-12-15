package com.goodgamestudios.galaxy.controller.serverCommands.account
{
   import com.adobe.serialization.json.JSON;
   import com.goodgamestudios.basic.constants.CommonGameStates;
   import com.goodgamestudios.basic.controller.BasicController;
   import com.goodgamestudios.basic.event.BasicUserEvent;
   import com.goodgamestudios.commanding.CommandController;
   import com.goodgamestudios.galaxy.constants.Constants_CliendCommands;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   import com.goodgamestudios.galaxy.constants.shared.ErrorCodes;
   import com.goodgamestudios.galaxy.controller.serverCommands.GalaxyCommand;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.GalaxyDialogHandler;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxySetFinalPlayerDialog;
   import com.goodgamestudios.galaxy.view.dialogs.standard.properties.GalaxyStandardOkDialogProperties;
   
   public class LRECommand extends GalaxyCommand
   {
      
      public function LRECommand()
      {
         super();
      }
      
      override protected function get cmdId() : String
      {
         return Constants_SFCommands.S2C_REGISTER;
      }
      
      override public function executeCommand(param1:int, param2:Array) : Boolean
      {
         var _loc3_:Object = null;
         var _loc4_:Object = null;
         switch(param1)
         {
            case ErrorCodes.ALL_OK:
               _loc3_ = com.adobe.serialization.json.JSON.decode(param2.shift());
               GalaxyModel.userData.parse_GPI(_loc3_);
               this.onSetPlayerVars();
               return true;
            case ErrorCodes.EMAIL_ALREADY_IN_USE:
            case ErrorCodes.INVALID_EMAIL:
            case ErrorCodes.INVALID_PASSWORD:
               GalaxyModel.userData.registrationErrorSignal.signal(param1);
               break;
            case ErrorCodes.INVALID_NAME:
            case ErrorCodes.NAME_INVALID_LENGTH:
            case ErrorCodes.USAGE_OF_BADWORDS:
            case ErrorCodes.BASE_NAME_ALREADY_IN_USE:
            case ErrorCodes.NAME_ALREADY_IN_USE:
               if(param2.length > 0)
               {
                  _loc4_ = com.adobe.serialization.json.JSON.decode(param2.shift());
               }
               GalaxyModel.userData.setNameSignal.signal([param1,_loc4_]);
               break;
            default:
               showErrorDialog(param1,param2);
         }
         return false;
      }
      
      private function onSetPlayerVars() : void
      {
         controller.dispatchEvent(new BasicUserEvent(BasicUserEvent.REGISTERED));
         GalaxyModel.localData.saveLoginData(GalaxyModel.userData.userName,GalaxyModel.userData.loginPwd,true);
         if(Boolean(env.isTest) || Boolean(env.isLocal))
         {
            layoutManager.hideAllPanels();
            layoutManager.showDialog(GalaxySetFinalPlayerDialog.NAME,new GalaxyStandardOkDialogProperties("","",this.startTutorial));
         }
         else
         {
            this.startTutorial();
            GalaxyDialogHandler.getInstance().blockDialogs = true;
         }
      }
      
      private function startTutorial() : void
      {
         CommandController.instance.executeCommand(BasicController.COMMAND_USERTUNNEL_STATE,CommonGameStates.GAME_JOINED);
         layoutManager.backgroundComponent.show();
         layoutManager.backgroundComponent.startProgressBar();
         CommandController.instance.executeCommand(Constants_CliendCommands.COMMAND_GALAXY_REQUEST_STARTUP_DATA);
      }
   }
}

