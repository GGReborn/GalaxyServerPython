package com.goodgamestudios.galaxy.model.components.battle.actions
{
   import com.goodgamestudios.galaxy.constants.shared.SharedBalancing;
   import com.goodgamestudios.galaxy.model.components.battle.GalaxyBattleData;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   
   public class BSUBattleActionCommand extends BasicBattleActionCommand
   {
      
      public function BSUBattleActionCommand(param1:GalaxyBattleData)
      {
         super(param1);
      }
      
      override public function parseData(param1:Object) : void
      {
         var _loc2_:GalaxyWorldObjectVO = null;
         battleModel.unitsSpeedBoost = SharedBalancing.BATTLE_SPEEDUP_FACTOR;
         for each(_loc2_ in battleModel.unitsInFight)
         {
            battleModel.moveUnitSignal.signal(_loc2_);
         }
      }
   }
}

