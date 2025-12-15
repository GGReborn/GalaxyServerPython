package com.goodgamestudios.galaxy.model.components.battle.actions
{
   import com.goodgamestudios.galaxy.model.components.battle.GalaxyBattleData;
   
   public class BasicBattleActionCommand
   {
      
      protected var battleModel:GalaxyBattleData;
      
      public function BasicBattleActionCommand(param1:GalaxyBattleData)
      {
         super();
         this.battleModel = param1;
      }
      
      public function parseData(param1:Object) : void
      {
      }
   }
}

