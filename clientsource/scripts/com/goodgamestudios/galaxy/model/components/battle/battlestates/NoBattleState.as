package com.goodgamestudios.galaxy.model.components.battle.battlestates
{
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.battle.GalaxyBattleData;
   
   public class NoBattleState extends AbstractBattleState
   {
      
      public function NoBattleState(param1:GalaxyBattleData)
      {
         super(param1);
      }
      
      override public function init() : void
      {
         battleData.inBattle = false;
      }
      
      override public function parseBattleInfo(param1:Object, param2:Boolean) : void
      {
         this.init();
         if(!GalaxyModel.stationData.isUserStation)
         {
            battleData.stationIsNotUnderAttackSignal.signal();
         }
      }
   }
}

