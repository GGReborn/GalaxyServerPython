package com.goodgamestudios.signal
{
   public class IntSignal extends GoodgameSignal
   {
      
      public function IntSignal()
      {
         super(int);
      }
      
      public function signal(param1:int) : void
      {
         super.dispatch(param1);
      }
   }
}

