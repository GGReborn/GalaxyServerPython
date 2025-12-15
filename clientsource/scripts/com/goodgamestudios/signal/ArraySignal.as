package com.goodgamestudios.signal
{
   public class ArraySignal extends GoodgameSignal
   {
      
      public function ArraySignal()
      {
         super(Array);
      }
      
      public function signal(param1:Array) : void
      {
         super.dispatch(param1);
      }
   }
}

