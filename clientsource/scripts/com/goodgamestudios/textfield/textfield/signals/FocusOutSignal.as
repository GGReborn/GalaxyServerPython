package com.goodgamestudios.textfield.textfield.signals
{
   import com.goodgamestudios.textfield.textfield.IBasicGGSTextField;
   import flash.events.FocusEvent;
   
   public class FocusOutSignal extends GGSTextFieldSignal
   {
      
      public function FocusOutSignal()
      {
         super();
         mappedEventType = FocusEvent.FOCUS_OUT;
      }
      
      public function dispatchTyped(param1:IBasicGGSTextField) : void
      {
         super.dispatch(param1);
      }
   }
}

