package com.goodgamestudios.galaxy.model.components.battle.actions
{
   import com.goodgamestudios.galaxy.model.components.battle.GalaxyBattleData;
   
   public class BRSBattleActionCommand extends BasicBattleActionCommand
   {
      
      public function BRSBattleActionCommand(param1:GalaxyBattleData)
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
               this.parseBRS(_loc2_);
            }
         }
         else
         {
            this.parseBRS(param1);
         }
      }
      
      private function parseBRS(param1:Object) : void
      {
         if(!param1)
         {
            return;
         }
         battleModel.battleResourceChangeSignal.signal(param1);
      }
   }
}

