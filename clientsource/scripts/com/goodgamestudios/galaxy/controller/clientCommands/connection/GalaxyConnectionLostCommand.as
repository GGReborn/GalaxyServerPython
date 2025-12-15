package com.goodgamestudios.galaxy.controller.clientCommands.connection
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.basic.controller.clientCommands.BasicConnectionLostCommand;
   import com.goodgamestudios.basic.view.BasicLayoutManager;
   import com.goodgamestudios.basic.view.CommonDialogNames;
   import com.goodgamestudios.basic.view.dialogs.BasicReconnectDialogProperties;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.GalaxyDialogHandler;
   
   public class GalaxyConnectionLostCommand extends BasicConnectionLostCommand
   {
      
      public function GalaxyConnectionLostCommand()
      {
         super();
      }
      
      override public function execute(param1:Object = null) : void
      {
         GalaxyDialogHandler.getInstance().destroy();
         GalaxyModel.tutorialData.destroy();
         if(layoutManager.currentState == BasicLayoutManager.STATE_LOGIN)
         {
            GalaxyModel.smartfoxClient.onNoConnectionSignal.signal();
            return;
         }
         layoutManager.clearAllLayoutContent();
         super.execute(param1);
      }
      
      override protected function showForcedDisconnectDialog() : void
      {
         layoutManager.showDialog(CommonDialogNames.ReconnectDialog_NAME,new BasicReconnectDialogProperties(GenericTextIds.ALERT_LOGGEDOUT_TITLE,Constants_XML_Ids.STANDARD_COPY_LOGGEDOUT,onReconnect,GenericTextIds.BUTTON_RECONNECT));
      }
   }
}

