package com.goodgamestudios.textfield.textfield.signals
{
   import com.goodgamestudios.textfield.textfield.IBasicGGSTextField;
   import flash.events.FocusEvent;
   
   public class FocusInSignal extends GGSTextFieldSignal
   {
      
      public function FocusInSignal()
      {
         super();
         mappedEventType = FocusEvent.FOCUS_IN;
      }
      
      public function dispatchTyped(param1:IBasicGGSTextField) : void
      {
         super.dispatch(param1);
      }
   }
}

