package com.goodgamestudios.textfield.textfield.signals
{
   import flash.events.KeyboardEvent;
   
   public class KeyDownSignal extends GGSTextFieldSignal
   {
      
      public function KeyDownSignal()
      {
         super();
         mappedEventType = KeyboardEvent.KEY_DOWN;
      }
      
      public function dispatchTyped(param1:KeyboardEvent) : void
      {
         super.dispatch(param1);
      }
   }
}

