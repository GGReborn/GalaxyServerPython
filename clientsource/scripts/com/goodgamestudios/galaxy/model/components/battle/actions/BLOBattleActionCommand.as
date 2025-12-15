package com.goodgamestudios.galaxy.model.components.battle.actions
{
   import com.goodgamestudios.commanding.CommandController;
   import com.goodgamestudios.galaxy.constants.Constants_CliendCommands;
   import com.goodgamestudios.galaxy.constants.Constants_Time;
   import com.goodgamestudios.galaxy.constants.shared.SharedBalancing;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.battle.GalaxyBattleData;
   import com.goodgamestudios.galaxy.model.components.battle.GalaxyBattleLogData;
   import flash.utils.Dictionary;
   import flash.utils.getTimer;
   
   public class BLOBattleActionCommand extends BasicBattleActionCommand
   {
      
      public function BLOBattleActionCommand(param1:GalaxyBattleData)
      {
         super(param1);
      }
      
      public static function onTutorialBLO() : void
      {
         GalaxyModel.tutorialData.currentStep.processUserInteraction(onTutorialBLO);
      }
      
      override public function parseData(param1:Object) : void
      {
         if(!param1)
         {
            return;
         }
         battleModel.battleLog = new GalaxyBattleLogData();
         battleModel.battleLog.parseLog(param1);
         this.computeBattleLogVisibility(battleModel.battleLog);
         if(GalaxyModel.tutorialData.active)
         {
            onTutorialBLO();
         }
         this.onBattleWaveEnd();
      }
      
      private function onBattleWaveEnd() : void
      {
         var _loc1_:* = undefined;
         var _loc2_:* = false;
         var _loc3_:* = false;
         for(_loc1_ in battleModel.unitsInFight)
         {
            delete battleModel.unitsInFight[_loc1_];
         }
         _loc2_ = battleModel.battleLog.attackerID == GalaxyModel.userData.playerID;
         _loc3_ = battleModel.battleLog.winnerID == GalaxyModel.userData.playerID;
         if(_loc2_ && _loc3_)
         {
            battleModel.battleDestroyAllBuildingsSignal.signal();
         }
         battleModel.unitsInFight = new Dictionary();
         battleModel.removeAllUnitsSignal.signal();
      }
      
      private function computeBattleLogVisibility(param1:GalaxyBattleLogData) : void
      {
         var _loc2_:Boolean = false;
         if(param1.ownerStationID != GalaxyModel.stationData.stationID && !GalaxyModel.stationData.isUserStation || GalaxyModel.tutorialData.active)
         {
            _loc2_ = false;
         }
         else
         {
            _loc2_ = true;
            battleModel.battleRefightDuration = SharedBalancing.BATTLE_TIME_BETWEEN_WAVES_SECONDS * Constants_Time.SEC2MILLISEC + getTimer();
         }
         CommandController.instance.executeCommand(Constants_CliendCommands.COMMAND_SHOW_BATTLE_REPORT,[param1,_loc2_]);
      }
   }
}

