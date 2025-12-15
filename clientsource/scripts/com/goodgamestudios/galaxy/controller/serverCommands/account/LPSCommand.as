package com.goodgamestudios.galaxy.controller.serverCommands.account
{
   import com.adobe.serialization.json.JSON;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   import com.goodgamestudios.galaxy.constants.shared.ErrorCodes;
   import com.goodgamestudios.galaxy.controller.serverCommands.GalaxyCommand;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   
   public class LPSCommand extends GalaxyCommand
   {
      
      public function LPSCommand()
      {
         super();
      }
      
      public static function onSetStationName() : void
      {
         GalaxyModel.tutorialData.currentStep.processUserInteraction(onSetStationName);
      }
      
      override protected function get cmdId() : String
      {
         return Constants_SFCommands.S2C_SET_PLAYER_STATIONNAME;
      }
      
      override public function executeCommand(param1:int, param2:Array) : Boolean
      {
         var _loc3_:Object = null;
         switch(param1)
         {
            case ErrorCodes.ALL_OK:
               GalaxyModel.userData.setStationNameSignal.signal([param1]);
               if(GalaxyModel.tutorialData.active)
               {
                  onSetStationName();
               }
               return true;
            case ErrorCodes.NAME_ALREADY_IN_USE:
            case ErrorCodes.USAGE_OF_BADWORDS:
            case ErrorCodes.NAME_INVALID_LENGTH:
            case ErrorCodes.INVALID_NAME:
            case ErrorCodes.BASE_NAME_ALREADY_IN_USE:
               if(param2.length > 0)
               {
                  _loc3_ = com.adobe.serialization.json.JSON.decode(param2.shift());
               }
               GalaxyModel.userData.setStationNameSignal.signal([param1,_loc3_]);
               return false;
            default:
               showErrorDialog(param1,param2);
               return false;
         }
      }
   }
}

