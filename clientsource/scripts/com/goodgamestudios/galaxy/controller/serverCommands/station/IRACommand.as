package com.goodgamestudios.galaxy.controller.serverCommands.station
{
   import com.adobe.serialization.json.JSON;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   import com.goodgamestudios.galaxy.constants.shared.ErrorCodes;
   import com.goodgamestudios.galaxy.controller.serverCommands.GalaxyCommand;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   
   public class IRACommand extends GalaxyCommand
   {
      
      public function IRACommand()
      {
         super();
      }
      
      override protected function get cmdId() : String
      {
         return Constants_SFCommands.S2C_REPAIR_ALL;
      }
      
      override public function executeCommand(param1:int, param2:Array) : Boolean
      {
         var _loc3_:String = null;
         var _loc4_:Object = null;
         switch(param1)
         {
            case ErrorCodes.ALL_OK:
               _loc3_ = param2.shift();
               _loc4_ = com.adobe.serialization.json.JSON.decode(_loc3_);
               if(_loc4_.B)
               {
                  GalaxyModel.stationData.parse_IRA(_loc4_);
               }
               else
               {
                  GalaxyModel.stationData.allBuildingsRepairedSignal.signal();
               }
               GalaxyModel.userData.parseRepairInfo(_loc4_.BID,0);
               break;
            default:
               showErrorDialog(param1,param2);
         }
         return false;
      }
   }
}

