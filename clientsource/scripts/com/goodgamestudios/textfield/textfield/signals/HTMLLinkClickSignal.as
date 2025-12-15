package com.goodgamestudios.textfield.textfield.signals
{
   import com.goodgamestudios.textfield.textfield.IBasicGGSTextField;
   
   public class HTMLLinkClickSignal extends GGSTextFieldSignal
   {
      
      public static const HTML_LINK_CLICK:String = "htmlLinkClick";
      
      public function HTMLLinkClickSignal()
      {
         super();
         mappedEventType = HTML_LINK_CLICK;
      }
      
      public function dispatchTyped(param1:IBasicGGSTextField, param2:String) : void
      {
         super.dispatch(param1,param2);
      }
   }
}

