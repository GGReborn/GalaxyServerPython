package com.goodgamestudios.galaxy.model.components.battle.signals
{
   import com.goodgamestudios.galaxy.model.components.battle.vo.BattleActionFireVO;
   import com.goodgamestudios.signal.GoodgameSignal;
   
   public class BattleActionFireSignal extends GoodgameSignal
   {
      
      public function BattleActionFireSignal()
      {
         super(BattleActionFireVO);
      }
      
      public function signal(param1:BattleActionFireVO) : void
      {
         super.dispatch(param1);
      }
   }
}

