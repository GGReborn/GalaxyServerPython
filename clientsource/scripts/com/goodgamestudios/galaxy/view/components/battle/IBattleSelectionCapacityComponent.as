package com.goodgamestudios.galaxy.view.components.battle
{
   public interface IBattleSelectionCapacityComponent
   {
      
      function updateCapacity() : void;
      
      function lock() : void;
      
      function get locked() : Boolean;
      
      function unlocked() : void;
      
      function destroy() : void;
      
      function hide() : void;
      
      function show() : void;
   }
}

