package com.goodgamestudios.galaxy.model.components.battle.actions
{
   import com.goodgamestudios.galaxy.model.components.battle.GalaxyBattleData;
   
   public class BUSBattleActionCommand extends BasicBattleActionCommand
   {
      
      public function BUSBattleActionCommand(param1:GalaxyBattleData)
      {
         super(param1);
      }
      
      override public function parseData(param1:Object) : void
      {
         var _loc2_:Object = null;
         if(param1 is Array)
         {
            for each(_loc2_ in param1)
            {
               this.parseBUS(_loc2_);
            }
         }
         else
         {
            this.parseBUS(param1);
         }
      }
      
      private function parseBUS(param1:Object) : void
      {
         if(!param1)
         {
            return;
         }
         battleModel.updateUnitSpeedSignal.signal(param1);
      }
   }
}

