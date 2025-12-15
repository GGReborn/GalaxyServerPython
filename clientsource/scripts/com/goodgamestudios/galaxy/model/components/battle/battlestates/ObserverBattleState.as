package com.goodgamestudios.galaxy.model.components.battle.battlestates
{
   import com.goodgamestudios.galaxy.constants.Constants_LayoutStates;
   import com.goodgamestudios.galaxy.constants.shared.BaseType;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.battle.GalaxyBattleData;
   import com.goodgamestudios.galaxy.view.panels.GalaxyBlendPanel;
   import com.goodgamestudios.galaxy.view.panels.battle.GalaxyBattleAttackerRewardPanel;
   import com.goodgamestudios.galaxy.view.panels.battle.GalaxyBattleUnitLifeStatusPanel;
   import com.goodgamestudios.galaxy.view.panels.battle.GalaxyBattleUnitSelectionPanel;
   import com.goodgamestudios.galaxy.view.panels.battle.GalaxyEnemyStatePanel;
   import com.goodgamestudios.galaxy.view.panels.battle.GalaxyEnemyVsEnemyStatePanel;
   import com.goodgamestudios.galaxy.view.panels.battle.GalaxyScoutPanel;
   import com.goodgamestudios.galaxy.view.panels.booster.GalaxyBoosterPanel;
   import com.goodgamestudios.galaxy.view.panels.quest.GalaxyQuestPanel;
   
   public class ObserverBattleState extends AbstractBattleState
   {
      
      public function ObserverBattleState(param1:GalaxyBattleData)
      {
         super(param1);
      }
      
      override public function parseBattleInfo(param1:Object, param2:Boolean) : void
      {
         super.init();
         super.parseBattleInfo(param1,param2);
         this.customizeLayout();
      }
      
      override public function isObserver() : Boolean
      {
         return true;
      }
      
      override public function setLayoutState() : void
      {
         switch(GalaxyModel.stationData.stationInfo.objectType)
         {
            case BaseType.PVE:
               layoutManager.state = Constants_LayoutStates.STATE_PVE_STATION;
               break;
            case BaseType.PVP:
            case BaseType.UNDEFINED:
            default:
               layoutManager.state = Constants_LayoutStates.STATE_OTHER_STATION;
         }
         this.customizeLayout();
      }
      
      private function customizeLayout() : void
      {
         if(layoutManager.currentState != Constants_LayoutStates.STATE_ATTACK)
         {
            layoutManager.showPanel(GalaxyEnemyVsEnemyStatePanel.NAME);
            layoutManager.hidePanel(GalaxyScoutPanel.NAME);
            layoutManager.showPanel(GalaxyScoutPanel.NAME);
            layoutManager.hidePanel(GalaxyEnemyStatePanel.NAME);
            layoutManager.hidePanel(GalaxyBoosterPanel.NAME);
            layoutManager.hidePanel(GalaxyBlendPanel.NAME);
         }
         else if(layoutManager.currentState == Constants_LayoutStates.STATE_ATTACK)
         {
            layoutManager.showPanel(GalaxyEnemyVsEnemyStatePanel.NAME);
            layoutManager.showPanel(GalaxyScoutPanel.NAME);
            layoutManager.hidePanel(GalaxyEnemyStatePanel.NAME);
            layoutManager.hidePanel(GalaxyBattleUnitSelectionPanel.NAME);
            layoutManager.hidePanel(GalaxyBattleAttackerRewardPanel.NAME);
            layoutManager.hidePanel(GalaxyBattleUnitLifeStatusPanel.NAME);
            layoutManager.hidePanel(GalaxyQuestPanel.NAME);
         }
      }
   }
}

