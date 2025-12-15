package com.goodgamestudios.galaxy.model.components.battle.battlestates
{
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   
   public interface IBattleState
   {
      
      function init() : void;
      
      function parseBattleInfo(param1:Object, param2:Boolean) : void;
      
      function isObserver() : Boolean;
      
      function isDefender() : Boolean;
      
      function isAttacker() : Boolean;
      
      function setLayoutState() : void;
      
      function dispose() : void;
      
      function get layoutManager() : GalaxyLayoutManager;
   }
}

