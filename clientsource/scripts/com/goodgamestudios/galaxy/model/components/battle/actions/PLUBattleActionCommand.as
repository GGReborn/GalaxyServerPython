package com.goodgamestudios.galaxy.model.components.battle.actions
{
   import com.goodgamestudios.galaxy.constants.Constants_Tutorial;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.battle.GalaxyBattleData;
   
   public class PLUBattleActionCommand extends BasicBattleActionCommand
   {
      
      public function PLUBattleActionCommand(param1:GalaxyBattleData)
      {
         super(param1);
      }
      
      public static function onPlaceOneUnitInTutorial() : void
      {
         GalaxyModel.tutorialData.currentStep.processUserInteraction(onPlaceOneUnitInTutorial);
      }
      
      public static function onPlaceRestUnitsInTutorial() : void
      {
         GalaxyModel.tutorialData.currentStep.processUserInteraction(onPlaceRestUnitsInTutorial);
      }
      
      override public function parseData(param1:Object) : void
      {
         if(!param1)
         {
            return;
         }
         battleModel.unitSelectionManager.disposeSelectedUnits();
         var _loc2_:Array = param1.UL;
         this.parseNewUnitsList(_loc2_);
         if(GalaxyModel.tutorialData.active)
         {
            if(battleModel.unitSelectionManager.getAmountofFightingUnits() <= Constants_Tutorial.TO_SELECT_REST_UNITS_AMOUNT)
            {
               onPlaceOneUnitInTutorial();
            }
            else
            {
               onPlaceRestUnitsInTutorial();
            }
         }
      }
      
      private function parseNewUnitsList(param1:Array) : void
      {
         var _loc2_:Object = null;
         for each(_loc2_ in param1)
         {
            battleModel.addUnit(_loc2_);
         }
      }
   }
}

