package com.goodgamestudios.signal
{
   public class ObjectSignal extends GoodgameSignal
   {
      
      public function ObjectSignal()
      {
         super(Object);
      }
      
      public function signal(param1:Object) : void
      {
         super.dispatch(param1);
      }
   }
}

