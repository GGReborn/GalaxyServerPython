package com.goodgamestudios.galaxy.model.components.battle.battlestates
{
   import com.goodgamestudios.galaxy.model.components.battle.GalaxyBattleData;
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   
   public class AbstractBattleState implements IBattleState
   {
      
      protected var battleData:GalaxyBattleData;
      
      public function AbstractBattleState(param1:GalaxyBattleData)
      {
         super();
         this.battleData = param1;
      }
      
      public function init() : void
      {
         this.battleData.inBattle = true;
      }
      
      public function parseBattleInfo(param1:Object, param2:Boolean) : void
      {
         var _loc3_:Object = null;
         this.init();
         this.battleData.buildingsInBattleStateSignal.signal(true);
         for each(_loc3_ in param1.BU)
         {
            this.battleData.addUnit(_loc3_,param2);
            this.battleData.moveUnit(_loc3_);
         }
      }
      
      public function isObserver() : Boolean
      {
         return false;
      }
      
      public function isDefender() : Boolean
      {
         return false;
      }
      
      public function isAttacker() : Boolean
      {
         return false;
      }
      
      public function setLayoutState() : void
      {
      }
      
      public function dispose() : void
      {
         this.battleData = null;
      }
      
      public function get layoutManager() : GalaxyLayoutManager
      {
         return GalaxyLayoutManager.getInstance();
      }
   }
}

