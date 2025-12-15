package com.goodgamestudios.signal
{
   public class NumberSignal extends GoodgameSignal
   {
      
      public function NumberSignal()
      {
         super(Number);
      }
      
      public function signal(param1:Number) : void
      {
         super.dispatch(param1);
      }
   }
}

