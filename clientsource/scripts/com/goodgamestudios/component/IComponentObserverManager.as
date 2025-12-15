package com.goodgamestudios.component
{
   public interface IComponentObserverManager
   {
      
      function notify(param1:int) : void;
      
      function subscripe(param1:AComponent) : void;
      
      function unsubscripe(param1:AComponent) : void;
      
      function unsubscripeAllObserver() : void;
   }
}

