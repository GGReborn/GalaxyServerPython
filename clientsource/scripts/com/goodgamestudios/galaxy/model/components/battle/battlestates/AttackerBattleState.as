package com.goodgamestudios.galaxy.model.components.battle.battlestates
{
   import com.goodgamestudios.galaxy.constants.Constants_LayoutStates;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.battle.GalaxyBattleData;
   
   public class AttackerBattleState extends AbstractBattleState
   {
      
      public function AttackerBattleState(param1:GalaxyBattleData)
      {
         super(param1);
      }
      
      override public function init() : void
      {
         super.init();
         GalaxyModel.stationData.userShield.destroyShield();
         battleData.unitSelectionManager.init(battleData.portalCapacity);
      }
      
      override public function isAttacker() : Boolean
      {
         return true;
      }
      
      override public function setLayoutState() : void
      {
         if(battleData.waveCount == 1)
         {
            layoutManager.state = Constants_LayoutStates.STATE_ATTACK;
         }
      }
   }
}

