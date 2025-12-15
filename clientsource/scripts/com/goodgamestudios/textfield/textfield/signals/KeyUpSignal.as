package com.goodgamestudios.textfield.textfield.signals
{
   import flash.events.KeyboardEvent;
   
   public class KeyUpSignal extends GGSTextFieldSignal
   {
      
      public function KeyUpSignal()
      {
         super();
         mappedEventType = KeyboardEvent.KEY_UP;
      }
      
      public function dispatchTyped(param1:KeyboardEvent) : void
      {
         super.dispatch(param1);
      }
   }
}

