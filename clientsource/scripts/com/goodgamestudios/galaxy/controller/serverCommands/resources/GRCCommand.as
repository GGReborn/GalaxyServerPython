package com.goodgamestudios.galaxy.controller.serverCommands.resources
{
   import com.adobe.serialization.json.JSON;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   import com.goodgamestudios.galaxy.constants.shared.ErrorCodes;
   import com.goodgamestudios.galaxy.controller.serverCommands.GalaxyCommand;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   
   public class GRCCommand extends GalaxyCommand
   {
      
      public function GRCCommand()
      {
         super();
      }
      
      override protected function get cmdId() : String
      {
         return Constants_SFCommands.S2C_GET_STATION_RESOURCES;
      }
      
      override public function executeCommand(param1:int, param2:Array) : Boolean
      {
         var _loc3_:Object = null;
         switch(param1)
         {
            case ErrorCodes.ALL_OK:
               _loc3_ = com.adobe.serialization.json.JSON.decode(param2.shift());
               if(GalaxyModel.stationData.isUserStation)
               {
                  GalaxyModel.stationData.stationResource.parseResources(_loc3_);
                  GalaxyModel.spacePortData.parseResources(_loc3_);
                  break;
               }
               GalaxyModel.spacePortData.parseResources(_loc3_);
               break;
            default:
               showErrorDialog(param1,param2);
         }
         return false;
      }
   }
}

