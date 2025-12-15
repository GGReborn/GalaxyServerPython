package com.goodgamestudios.galaxy.controller.serverCommands.account
{
   import com.adobe.serialization.json.JSON;
   import com.goodgamestudios.basic.model.components.BasicDialogHandler;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   import com.goodgamestudios.galaxy.constants.shared.ErrorCodes;
   import com.goodgamestudios.galaxy.controller.serverCommands.GalaxyCommand;
   import com.goodgamestudios.galaxy.model.components.GalaxyDialogHandler;
   import com.goodgamestudios.galaxy.view.dialogs.dailylogin.GalaxyDailyLoginBonusDialog;
   import com.goodgamestudios.galaxy.view.dialogs.dailylogin.properties.GalaxyDailyLoginBonusDialogProperties;
   
   public class LIBCommand extends GalaxyCommand
   {
      
      public function LIBCommand()
      {
         super();
      }
      
      override protected function get cmdId() : String
      {
         return Constants_SFCommands.S2C_LOGIN_BONUS;
      }
      
      override public function executeCommand(param1:int, param2:Array) : Boolean
      {
         var _loc3_:Object = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:GalaxyDailyLoginBonusDialogProperties = null;
         switch(param1)
         {
            case ErrorCodes.ALL_OK:
               _loc3_ = com.adobe.serialization.json.JSON.decode(param2.shift());
               _loc4_ = int(_loc3_.S);
               _loc5_ = int(_loc3_.L);
               _loc6_ = new GalaxyDailyLoginBonusDialogProperties();
               _loc6_.day = _loc4_;
               _loc6_.level = _loc5_;
               GalaxyDialogHandler.getInstance().registerDialogs(GalaxyDailyLoginBonusDialog.NAME,_loc6_,true,BasicDialogHandler.PRIORITY_TOP);
               break;
            default:
               showErrorDialog(param1,param2);
         }
         return false;
      }
   }
}

