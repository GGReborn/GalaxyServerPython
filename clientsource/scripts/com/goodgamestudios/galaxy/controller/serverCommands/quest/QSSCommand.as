package com.goodgamestudios.galaxy.controller.serverCommands.quest
{
   import com.adobe.serialization.json.JSON;
   import com.goodgamestudios.commanding.CommandController;
   import com.goodgamestudios.galaxy.constants.Constants_CliendCommands;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   import com.goodgamestudios.galaxy.constants.shared.ErrorCodes;
   import com.goodgamestudios.galaxy.controller.serverCommands.GalaxyCommand;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   
   public class QSSCommand extends GalaxyCommand
   {
      
      public function QSSCommand()
      {
         super();
      }
      
      override protected function get cmdId() : String
      {
         return Constants_SFCommands.S2C_SHOW_STARTUP_QUESTS;
      }
      
      override public function executeCommand(param1:int, param2:Array) : Boolean
      {
         var _loc3_:Object = null;
         switch(param1)
         {
            case ErrorCodes.ALL_OK:
               _loc3_ = com.adobe.serialization.json.JSON.decode(param2.shift());
               GalaxyModel.questData.parseQUS(_loc3_);
               GalaxyModel.tutorialData.currentStepId = _loc3_.tcs.S;
               if(GalaxyModel.tutorialData.active)
               {
                  GalaxyModel.tutorialData.initsNeededViewElements();
                  GalaxyModel.questData.getRewardFromDoneQuests();
                  GalaxyModel.tutorialData.initTutorialStep();
                  GalaxyModel.tutorialData.currentStep.startThisStep();
               }
               else
               {
                  CommandController.instance.executeCommand(Constants_CliendCommands.COMMAND_HONOR_NEXT_TEASER_SHOW);
               }
               if(GalaxyModel.stationData.joinedStationFromOutGame)
               {
                  GalaxyModel.stationData.joinedStationFromOutGameSignal.signal();
               }
               break;
            default:
               showErrorDialog(param1,param2);
         }
         return false;
      }
   }
}

