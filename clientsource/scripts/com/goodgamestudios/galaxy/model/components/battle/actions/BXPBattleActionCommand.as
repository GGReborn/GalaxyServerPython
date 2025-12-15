package com.goodgamestudios.galaxy.model.components.battle.actions
{
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.battle.GalaxyBattleData;
   
   public class BXPBattleActionCommand extends BasicBattleActionCommand
   {
      
      public function BXPBattleActionCommand(param1:GalaxyBattleData)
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
               this.parseBXP(_loc2_);
            }
         }
         else
         {
            this.parseBXP(param1);
         }
      }
      
      private function parseBXP(param1:Object) : void
      {
         var _loc2_:int = 0;
         if(!param1)
         {
            return;
         }
         if(battleModel.isPlayerAttacker)
         {
            _loc2_ = int(param1.XP);
            if(_loc2_ > 0)
            {
               GalaxyModel.userData.userXP += _loc2_;
               battleModel.battleXpChangeSignal.signal([_loc2_,param1.ID]);
            }
         }
      }
   }
}

