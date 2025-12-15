package com.goodgamestudios.galaxy.controller.serverCommands.account
{
   import com.goodgamestudios.basic.model.components.BasicDialogHandler;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   import com.goodgamestudios.galaxy.constants.shared.ErrorCodes;
   import com.goodgamestudios.galaxy.controller.serverCommands.GalaxyCommand;
   import com.goodgamestudios.galaxy.model.components.GalaxyDialogHandler;
   import com.goodgamestudios.galaxy.view.dialogs.mailverification.GalaxyMailVerificationConfirmedDialog;
   
   public class LECCommand extends GalaxyCommand
   {
      
      public function LECCommand()
      {
         super();
      }
      
      override protected function get cmdId() : String
      {
         return Constants_SFCommands.S2C_EMAIL_CONFIRMED;
      }
      
      override public function executeCommand(param1:int, param2:Array) : Boolean
      {
         switch(param1)
         {
            case ErrorCodes.ALL_OK:
               GalaxyDialogHandler.getInstance().registerDialogs(GalaxyMailVerificationConfirmedDialog.NAME,null,true,BasicDialogHandler.PRIORITY_MIDDLE);
         }
         return false;
      }
   }
}

