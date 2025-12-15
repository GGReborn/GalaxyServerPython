package com.goodgamestudios.observer
{
   public interface IUpdatable
   {
      
      function get updateInterval() : int;
      
      function set updateInterval(param1:int) : void;
      
      function update(param1:Number) : void;
      
      function executeUpdate(param1:Number) : void;
      
      function destroy() : void;
   }
}

