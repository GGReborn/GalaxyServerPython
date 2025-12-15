package com.goodgamestudios.galaxy.controller.serverCommands.battle
{
   import com.adobe.serialization.json.JSON;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   import com.goodgamestudios.galaxy.constants.shared.ErrorCodes;
   import com.goodgamestudios.galaxy.controller.serverCommands.GalaxyCommand;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.dialogs.portalwarp.GalaxyPortalWarpRequestDialog;
   
   public class BSCCommand extends GalaxyCommand
   {
      
      public function BSCCommand()
      {
         super();
      }
      
      override protected function get cmdId() : String
      {
         return Constants_SFCommands.S2C_BATTLE_CONTINUE;
      }
      
      override public function executeCommand(param1:int, param2:Array) : Boolean
      {
         var _loc3_:String = null;
         var _loc4_:Object = null;
         switch(param1)
         {
            case ErrorCodes.ALL_OK:
               layoutManager.hideAllDialogs();
               _loc3_ = param2.shift();
               _loc4_ = com.adobe.serialization.json.JSON.decode(_loc3_);
               GalaxyModel.constructedUnitsData.parseSAU(_loc4_.sau);
               GalaxyModel.battleData.executeActionCommand(this.cmdId,_loc4_);
               break;
            case ErrorCodes.NO_LOADED_PORTALWARP:
               layoutManager.showDialog(GalaxyPortalWarpRequestDialog.NAME,null);
               break;
            default:
               showErrorDialog(param1,param2);
         }
         return false;
      }
   }
}

