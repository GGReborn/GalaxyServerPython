package com.goodgamestudios.textfield.textfield.signals
{
   import com.goodgamestudios.textfield.textfield.IBasicGGSTextField;
   import flash.events.TextEvent;
   
   public class TextInputSignal extends GGSTextFieldSignal
   {
      
      public function TextInputSignal()
      {
         super();
         mappedEventType = TextEvent.TEXT_INPUT;
      }
      
      public function dispatchTyped(param1:IBasicGGSTextField) : void
      {
         super.dispatch(param1);
      }
   }
}

