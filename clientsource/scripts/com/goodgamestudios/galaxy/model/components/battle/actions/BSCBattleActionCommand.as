package com.goodgamestudios.galaxy.model.components.battle.actions
{
   import com.goodgamestudios.galaxy.model.components.battle.GalaxyBattleData;
   
   public class BSCBattleActionCommand extends BasicBattleActionCommand
   {
      
      public function BSCBattleActionCommand(param1:GalaxyBattleData)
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
         battleModel.waveCount = param1.WC;
         battleModel.setBattleDuration();
         battleModel.setUpBattle();
      }
   }
}

