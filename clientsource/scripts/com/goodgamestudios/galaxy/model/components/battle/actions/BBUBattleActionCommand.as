package com.goodgamestudios.galaxy.model.components.battle.actions
{
   import com.goodgamestudios.galaxy.model.components.battle.GalaxyBattleData;
   
   public class BBUBattleActionCommand extends BasicBattleActionCommand
   {
      
      public function BBUBattleActionCommand(param1:GalaxyBattleData)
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
               this.parseBBU(_loc2_);
            }
         }
         else
         {
            this.parseBBU(param1);
         }
      }
      
      private function parseBBU(param1:Object) : void
      {
         if(!param1)
         {
            return;
         }
         battleModel.battleBuffObjectSignal.signal(param1);
      }
   }
}

