package com.goodgamestudios.galaxy.controller.clientCommands.basic
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.basic.controller.clientCommands.BasicVerifyPlayerMailCommand;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   import com.goodgamestudios.galaxy.view.dialogs.mailverification.GalaxyMailVerificationDialog;
   import com.goodgamestudios.galaxy.view.dialogs.mailverification.GalaxyMailVerificationShippingDialog;
   import com.goodgamestudios.galaxy.view.panels.GalaxyVerificationPanel;
   
   public class GalaxyVerifyPlayerMailCommand extends BasicVerifyPlayerMailCommand
   {
      
      public function GalaxyVerifyPlayerMailCommand(param1:Boolean = false)
      {
         super(param1);
      }
      
      override protected function all_ok() : void
      {
         super.all_ok();
         this.layoutManager.hidePanel(GalaxyVerificationPanel.NAME);
         this.layoutManager.hideDialog(GalaxyMailVerificationDialog);
         this.layoutManager.showDialog(GalaxyMailVerificationShippingDialog.NAME);
      }
      
      override protected function email_already_verified() : void
      {
         super.email_already_verified();
         GalaxyModel.userData.mailVerificationErrorSignal.signal(GenericTextIds.REGISTER_ERROR_ACCOUNTALREADYEXISTS);
      }
      
      override protected function email_already_in_use() : void
      {
         super.email_already_in_use();
         GalaxyModel.userData.mailVerificationErrorSignal.signal(GenericTextIds.REGISTER_ERROR_ACCOUNTALREADYEXISTS);
      }
      
      override protected function email_blocked() : void
      {
         super.email_blocked();
         GalaxyModel.userData.mailVerificationErrorSignal.signal(Constants_XML_Ids.EMAILVERIFICATION_COPY_FAILURE);
      }
      
      protected function get layoutManager() : GalaxyLayoutManager
      {
         return GalaxyLayoutManager.getInstance();
      }
   }
}

