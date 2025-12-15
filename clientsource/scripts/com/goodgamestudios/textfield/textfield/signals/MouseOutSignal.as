package com.goodgamestudios.textfield.textfield.signals
{
   import com.goodgamestudios.textfield.textfield.IBasicGGSTextField;
   import flash.events.MouseEvent;
   
   public class MouseOutSignal extends GGSTextFieldSignal
   {
      
      public function MouseOutSignal()
      {
         super();
         mappedEventType = MouseEvent.MOUSE_OUT;
      }
      
      public function dispatchTyped(param1:IBasicGGSTextField) : void
      {
         super.dispatch(param1);
      }
   }
}

