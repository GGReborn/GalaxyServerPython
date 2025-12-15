package com.goodgamestudios.textfield.textfield.signals
{
   import com.goodgamestudios.textfield.textfield.IBasicGGSTextField;
   import flash.events.MouseEvent;
   
   public class MouseOverSignal extends GGSTextFieldSignal
   {
      
      public function MouseOverSignal()
      {
         super();
         mappedEventType = MouseEvent.MOUSE_OVER;
      }
      
      public function dispatchTyped(param1:IBasicGGSTextField) : void
      {
         super.dispatch(param1);
      }
   }
}

