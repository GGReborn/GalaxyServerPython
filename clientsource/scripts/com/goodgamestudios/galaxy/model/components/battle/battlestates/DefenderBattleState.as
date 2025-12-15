package com.goodgamestudios.galaxy.model.components.battle.battlestates
{
   import com.goodgamestudios.galaxy.constants.Constants_LayoutStates;
   import com.goodgamestudios.galaxy.model.components.battle.GalaxyBattleData;
   
   public class DefenderBattleState extends AbstractBattleState
   {
      
      public function DefenderBattleState(param1:GalaxyBattleData)
      {
         super(param1);
      }
      
      override public function parseBattleInfo(param1:Object, param2:Boolean) : void
      {
         super.init();
         super.parseBattleInfo(param1,param2);
         battleData.battleStartSignal.signal();
      }
      
      override public function isDefender() : Boolean
      {
         return true;
      }
      
      override public function setLayoutState() : void
      {
         layoutManager.state = Constants_LayoutStates.STATE_USER_STATION_IN_ATTACK;
      }
   }
}

