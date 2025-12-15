package com.goodgamestudios.galaxy.controller.serverCommands.outerspace
{
   import com.adobe.serialization.json.JSON;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   import com.goodgamestudios.galaxy.constants.shared.ErrorCodes;
   import com.goodgamestudios.galaxy.controller.serverCommands.GalaxyCommand;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   
   public class SSLCommand extends GalaxyCommand
   {
      
      public function SSLCommand()
      {
         super();
      }
      
      override protected function get cmdId() : String
      {
         return Constants_SFCommands.S2C_GET_SECTOR_STATON_LIST;
      }
      
      override public function executeCommand(param1:int, param2:Array) : Boolean
      {
         var _loc3_:Object = null;
         switch(param1)
         {
            case ErrorCodes.ALL_OK:
               _loc3_ = com.adobe.serialization.json.JSON.decode(param2.shift());
               GalaxyModel.outerSpaceSectorStationListData.parseSSL(_loc3_);
               break;
            default:
               showErrorDialog(param1,param2);
         }
         return false;
      }
   }
}

