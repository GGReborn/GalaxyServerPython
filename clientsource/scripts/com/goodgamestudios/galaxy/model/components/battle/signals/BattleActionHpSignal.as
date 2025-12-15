package com.goodgamestudios.galaxy.model.components.battle.signals
{
   import com.goodgamestudios.galaxy.model.components.battle.vo.BattleActionHpVO;
   import com.goodgamestudios.signal.GoodgameSignal;
   
   public class BattleActionHpSignal extends GoodgameSignal
   {
      
      public function BattleActionHpSignal()
      {
         super(BattleActionHpVO);
      }
      
      public function signal(param1:BattleActionHpVO) : void
      {
         super.dispatch(param1);
      }
   }
}

