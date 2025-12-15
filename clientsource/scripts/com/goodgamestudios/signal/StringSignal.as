package com.goodgamestudios.signal
{
   public class StringSignal extends GoodgameSignal
   {
      
      public function StringSignal()
      {
         super(String);
      }
      
      public function signal(param1:String) : void
      {
         super.dispatch(param1);
      }
   }
}

