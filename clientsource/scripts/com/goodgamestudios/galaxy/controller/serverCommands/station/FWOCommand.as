package com.goodgamestudios.galaxy.controller.serverCommands.station
{
   import com.adobe.serialization.json.JSON;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   import com.goodgamestudios.galaxy.constants.shared.ErrorCodes;
   import com.goodgamestudios.galaxy.controller.serverCommands.GalaxyCommand;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   
   public class FWOCommand extends GalaxyCommand
   {
      
      public function FWOCommand()
      {
         super();
      }
      
      public static function checkTutorial(param1:int) : void
      {
         GalaxyModel.tutorialData.waitForServerValidation = false;
         if(param1 == ErrorCodes.ALL_OK)
         {
            GalaxyModel.tutorialData.currentStep.processUserInteraction(checkTutorial);
         }
         else
         {
            GalaxyModel.tutorialData.currentStep.revertLastDoneSubStep();
         }
      }
      
      override protected function get cmdId() : String
      {
         return Constants_SFCommands.S2C_FINISH_WAITING_OBJECT;
      }
      
      override public function executeCommand(param1:int, param2:Array) : Boolean
      {
         var _loc3_:Object = null;
         switch(param1)
         {
            case ErrorCodes.ALL_OK:
               _loc3_ = com.adobe.serialization.json.JSON.decode(param2.shift());
               GalaxyModel.stationData.updateObjectInfo([_loc3_.O]);
               GalaxyModel.stationData.addNewObject(_loc3_);
               GalaxyModel.userData.parse_GXP(_loc3_.gxp);
               GalaxyModel.buildConstructionList.parse_SCL(_loc3_.scl);
               GalaxyModel.stationData.updateStation();
               if(GalaxyModel.tutorialData.active)
               {
                  checkTutorial(param1);
               }
               break;
            default:
               showErrorDialog(param1,param2);
         }
         return false;
      }
   }
}

