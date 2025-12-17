package com.goodgamestudios.galaxy.controller.serverCommands
{
   import com.goodgamestudios.basic.EnvGlobalsHandler;
   import com.goodgamestudios.basic.IEnvironmentGlobals;
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.basic.controller.BasicController;
   import com.goodgamestudios.basic.controller.commands.BasicCommand;
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.commanding.CommandController;
   import com.goodgamestudios.galaxy.constants.Constants_CliendCommands;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.ErrorCodes;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   import com.goodgamestudios.galaxy.view.dialogs.notenough.GalaxyNotEnoughPremiumDialog;
   import com.goodgamestudios.galaxy.view.dialogs.standard.GalaxyStandardOkDialog;
   import com.goodgamestudios.galaxy.view.dialogs.standard.properties.GalaxyStandardOkDialogProperties;
   import com.goodgamestudios.galaxy.view.dialogs.standard.properties.GalaxyStandardYesNoDialogProperties;
   
   public class GalaxyCommand extends BasicCommand
   {
      
      public function GalaxyCommand()
      {
         super();
      }
      
      protected function parseCommandVO(param1:Object, param2:BasicCommandVO) : BasicCommandVO
      {
         var _loc3_:String = null;
         for(_loc3_ in param1)
         {
            param2[_loc3_] = param1[_loc3_];
         }
         return param2;
      }
      
      protected function showErrorDialog(param1:int, param2:Array) : void
      {
         switch(param1)
         {
            case ErrorCodes.NOT_ENOUGH_CURRENCY_PREMIUM:
               this.layoutManager.showDialog(GalaxyNotEnoughPremiumDialog.NAME,new GalaxyStandardYesNoDialogProperties(Constants_XML_Ids.WARNING_TITLE_NOT_ENOUGH_PREMIUM,Constants_XML_Ids.WARNING_COPY_NOT_ENOUGH_PREMIUM,this.controller.onClickMoreMoney,null,null,GenericTextIds.BUTTON_OKAY,GenericTextIds.BUTTON_NO));
               break;
            case ErrorCodes.INVALID_EMAIL:
               this.layoutManager.showDialog(GalaxyStandardOkDialog.NAME,new GalaxyStandardOkDialogProperties(GenericTextIds.ALERT_INFORMATION,GenericTextIds.REGISTER_EMAILWRONG_COPY));
               break;
            case ErrorCodes.NOT_ENOUGH_FREE_POPULATION:
               this.layoutManager.showDialog(GalaxyStandardOkDialog.NAME,new GalaxyStandardOkDialogProperties(Constants_XML_Ids.ALERT_TITLE_REQUIRED_POPULATION,Constants_XML_Ids.ALERT_COPY_REQUIRED_POPULATION));
               break;
            case ErrorCodes.RESOURCE_COSTS_HIGHER_THAN_STORAGE_CAPACITY:
               this.layoutManager.showDialog(GalaxyStandardOkDialog.NAME,new GalaxyStandardOkDialogProperties(Constants_XML_Ids.ALERT_TITLE_LOW_RESOURCE_CAPACITY,Constants_XML_Ids.ALERT_COPY_LOW_RESOURCE_CAPACITY));
               break;
            case ErrorCodes.USAGE_OF_BADWORDS:
               CommandController.instance.executeCommand(Constants_CliendCommands.COMMAND_BADWORD_EXECUTE,[param2]);
               break;
            default:
               if(GalaxyModel.languageData.getTextById(GenericTextIds.ERRORCODE + param1) != "")
               {
                  this.layoutManager.showDialog(GalaxyStandardOkDialog.NAME,new GalaxyStandardOkDialogProperties(GenericTextIds.ALERT_INFORMATION,GenericTextIds.ERRORCODE + param1,this.onCloseErrorDialog));
               }
               else
               {
                  this.layoutManager.showDialog(GalaxyStandardOkDialog.NAME,new GalaxyStandardOkDialogProperties(GenericTextIds.ALERT_BUG,"Errorcode in " + cmdId + " : " + param1 + ": " + ErrorCodes.getErrorText(param1) + " " + param2.join("|"),this.onCloseErrorDialog));
               }
               this.checkForEvent(param1);
         }
      }
      
      protected function onCloseErrorDialog(param1:Object = null) : void
      {
      }
      
      private function checkForEvent(param1:int) : void
      {
         var _loc2_:int = param1;
         switch(0)
         {
         }
      }
      
      override protected function get env() : IEnvironmentGlobals
      {
         return EnvGlobalsHandler.globals;
      }
      
      protected function get controller() : BasicController
      {
         return BasicController.getInstance();
      }
      
      protected function get layoutManager() : GalaxyLayoutManager
      {
         return GalaxyLayoutManager.getInstance();
      }
   }
}

