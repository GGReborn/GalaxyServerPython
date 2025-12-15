package com.goodgamestudios.signal
{
   public class NoneValueSignal extends GoodgameSignal
   {
      
      public function NoneValueSignal()
      {
         super();
      }
      
      public function signal() : void
      {
         super.dispatch();
      }
   }
}

