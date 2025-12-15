package com.goodgamestudios.galaxy.model.components.battle.actions
{
   import com.goodgamestudios.galaxy.model.components.battle.GalaxyBattleData;
   
   public class BSTBattleActionCommand extends BasicBattleActionCommand
   {
      
      public function BSTBattleActionCommand(param1:GalaxyBattleData)
      {
         super(param1);
      }
      
      override public function parseData(param1:Object) : void
      {
         if(!param1)
         {
            return;
         }
         battleModel.dispose();
         battleModel.waveCount = GalaxyBattleData.FIRST_WAVE;
         battleModel.portalCapacity = param1.PC;
         battleModel.setBattleDuration();
         battleModel.parseAttackerData(param1);
         battleModel.setUpBattle();
      }
   }
}

