package com.goodgamestudios.textfield.textfield.signals
{
   import com.goodgamestudios.textfield.textfield.IBasicGGSTextField;
   import flash.events.MouseEvent;
   
   public class ClickSignal extends GGSTextFieldSignal
   {
      
      public function ClickSignal()
      {
         super();
         mappedEventType = MouseEvent.CLICK;
      }
      
      public function dispatchTyped(param1:IBasicGGSTextField) : void
      {
         super.dispatch(param1);
      }
   }
}

