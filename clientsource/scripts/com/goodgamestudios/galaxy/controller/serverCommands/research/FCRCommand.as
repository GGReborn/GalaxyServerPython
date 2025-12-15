package com.goodgamestudios.galaxy.controller.serverCommands.research
{
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   import com.goodgamestudios.galaxy.constants.shared.ErrorCodes;
   import com.goodgamestudios.galaxy.controller.serverCommands.GalaxyCommand;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.panels.research.GalaxyResearchPanel;
   
   public class FCRCommand extends GalaxyCommand
   {
      
      public function FCRCommand()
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
         return Constants_SFCommands.S2C_FAST_COMPLETE_RESEARCH;
      }
      
      override public function executeCommand(param1:int, param2:Array) : Boolean
      {
         if(GalaxyModel.tutorialData.active)
         {
            checkTutorial(param1);
            return true;
         }
         switch(param1)
         {
            case ErrorCodes.ALL_OK:
               layoutManager.showPanel(GalaxyResearchPanel.NAME);
               break;
            default:
               showErrorDialog(param1,param2);
         }
         return false;
      }
   }
}

