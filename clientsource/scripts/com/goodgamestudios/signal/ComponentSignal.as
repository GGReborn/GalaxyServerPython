package com.goodgamestudios.signal
{
   import com.goodgamestudios.component.AComponent;
   
   public class ComponentSignal extends GoodgameSignal
   {
      
      public function ComponentSignal()
      {
         super(AComponent);
      }
      
      public function signal(param1:AComponent) : void
      {
         super.dispatch(param1);
      }
   }
}

