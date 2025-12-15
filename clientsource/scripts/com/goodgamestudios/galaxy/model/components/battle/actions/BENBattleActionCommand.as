package com.goodgamestudios.galaxy.model.components.battle.actions
{
   import com.goodgamestudios.commanding.CommandController;
   import com.goodgamestudios.galaxy.constants.Constants_CliendCommands;
   import com.goodgamestudios.galaxy.constants.shared.SharedConstants;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.battle.GalaxyBattleData;
   
   public class BENBattleActionCommand extends BasicBattleActionCommand
   {
      
      public function BENBattleActionCommand(param1:GalaxyBattleData)
      {
         super(param1);
      }
      
      override public function parseData(param1:Object) : void
      {
         var _loc2_:int = int(param1.SID);
         if(battleModel.isPlayerObserver)
         {
            this.reloadJoinCurrentStation(_loc2_);
         }
         if(_loc2_ == GalaxyModel.stationData.stationID || _loc2_ == SharedConstants.TUTORIAL_PVE_BASE)
         {
            this.onBattleEnds();
         }
      }
      
      private function reloadJoinCurrentStation(param1:int) : void
      {
         CommandController.instance.executeCommand(Constants_CliendCommands.COMMAND_JOIN_STATION,[param1]);
      }
      
      private function onBattleEnds() : void
      {
         battleModel.dispose();
         battleModel.inBattle = false;
         battleModel.waveCount = GalaxyBattleData.INIT_WAVE;
         battleModel.battleEndSignal.signal();
      }
   }
}

