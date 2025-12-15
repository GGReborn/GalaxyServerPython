package com.goodgamestudios.galaxy.controller.clientCommands.basic
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.basic.controller.BasicController;
   import com.goodgamestudios.basic.controller.clientCommands.BasicLostPasswordCommand;
   import com.goodgamestudios.basic.controller.clientCommands.BasicUsertunnelStateCommand;
   import com.goodgamestudios.commanding.CommandController;
   import com.goodgamestudios.galaxy.model.components.GalaxyDialogHandler;
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   import com.goodgamestudios.galaxy.view.dialogs.standard.GalaxyStandardOkDialog;
   import com.goodgamestudios.galaxy.view.dialogs.standard.properties.GalaxyStandardOkDialogProperties;
   
   public class GalaxyLostPasswordCommand extends BasicLostPasswordCommand
   {
      
      public function GalaxyLostPasswordCommand(param1:Boolean = false)
      {
         super(param1);
      }
      
      override protected function all_ok() : void
      {
         super.all_ok();
         CommandController.instance.executeCommand(BasicController.COMMAND_USERTUNNEL_STATE,BasicUsertunnelStateCommand.INVALID_TRACKING);
         this.layoutManager.hideAllDialogs();
         this.layoutManager.showDialog(GalaxyStandardOkDialog.NAME,new GalaxyStandardOkDialogProperties(GenericTextIds.PASSWORD_CHANGE_TITLE,GenericTextIds.PASSWORD_CHANGE_COPY_SEND,null,GenericTextIds.BUTTON_OKAY));
      }
      
      override protected function general_error() : void
      {
         super.general_error();
         if(GalaxyDialogHandler.getInstance().blockDialogs)
         {
            return;
         }
         this.layoutManager.showDialog(GalaxyStandardOkDialog.NAME,new GalaxyStandardOkDialogProperties(GenericTextIds.ALERT_WATCHOUT,GenericTextIds.REGISTER_EMAILWRONG_COPY,this.allowDialogs,GenericTextIds.BUTTON_OKAY));
      }
      
      private function allowDialogs(param1:Object) : void
      {
         GalaxyDialogHandler.getInstance().blockDialogs = false;
      }
      
      protected function get layoutManager() : GalaxyLayoutManager
      {
         return GalaxyLayoutManager.getInstance();
      }
   }
}

