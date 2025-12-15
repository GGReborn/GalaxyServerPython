package com.goodgamestudios.observer
{
   public interface IObserver
   {
      
      function subscribeOnce(param1:IUpdatable) : void;
      
      function subscribe(param1:IUpdatable) : void;
      
      function unsubscribe(param1:IUpdatable) : void;
      
      function unsubscribeAllObserver() : void;
      
      function notify(param1:Number) : void;
   }
}

