package com.goodgamestudios.galaxy.controller.serverCommands.shop
{
   import com.adobe.serialization.json.JSON;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   import com.goodgamestudios.galaxy.constants.shared.ErrorCodes;
   import com.goodgamestudios.galaxy.controller.serverCommands.GalaxyCommand;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.tutorial.steps.UseResourcePackageTutorialStep;
   
   public class BIICommand extends GalaxyCommand
   {
      
      public function BIICommand()
      {
         super();
      }
      
      public static function onTutorialUseItem() : void
      {
         GalaxyModel.tutorialData.currentStep.processUserInteraction(onTutorialUseItem);
      }
      
      override protected function get cmdId() : String
      {
         return Constants_SFCommands.S2C_BUY_INVENTORY_ITEM;
      }
      
      override public function executeCommand(param1:int, param2:Array) : Boolean
      {
         var _loc3_:Object = null;
         switch(param1)
         {
            case ErrorCodes.ALL_OK:
               if(param2.length > 0)
               {
                  _loc3_ = com.adobe.serialization.json.JSON.decode(param2.shift());
                  GalaxyModel.globalInventory.parseGIG(_loc3_.GI);
               }
               GalaxyModel.premiumShopData.onBoughtConfirmedSignal.signal();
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

