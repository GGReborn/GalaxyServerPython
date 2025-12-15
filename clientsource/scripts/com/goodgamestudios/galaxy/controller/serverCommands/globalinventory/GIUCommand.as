package com.goodgamestudios.galaxy.controller.serverCommands.globalinventory
{
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   import com.goodgamestudios.galaxy.constants.shared.ErrorCodes;
   import com.goodgamestudios.galaxy.controller.serverCommands.GalaxyCommand;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.tutorial.steps.UseResourcePackageTutorialStep;
   
   public class GIUCommand extends GalaxyCommand
   {
      
      public function GIUCommand()
      {
         super();
      }
      
      public static function onTutorialUseItem() : void
      {
         GalaxyModel.tutorialData.currentStep.processUserInteraction(onTutorialUseItem);
      }
      
      override protected function get cmdId() : String
      {
         return Constants_SFCommands.S2C_GLOBAL_INVENTORY_USE_ITEM;
      }
      
      override public function executeCommand(param1:int, param2:Array) : Boolean
      {
         switch(param1)
         {
            case ErrorCodes.ALL_OK:
               if(GalaxyModel.tutorialData.active && GalaxyModel.tutorialData.currentStep is UseResourcePackageTutorialStep)
               {
                  onTutorialUseItem();
               }
               break;
            default:
               showErrorDialog(param1,param2);
         }
         return false;
      }
   }
}

