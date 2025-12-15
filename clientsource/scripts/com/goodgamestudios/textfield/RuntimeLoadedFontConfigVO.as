package com.goodgamestudios.textfield
{
   import flash.text.TextFormat;
   
   public class RuntimeLoadedFontConfigVO extends FontConfigVO
   {
      
      public var ggsLanguageCode:String;
      
      public function RuntimeLoadedFontConfigVO(param1:String)
      {
         super();
         this.ggsLanguageCode = param1;
         debugColor = 16711680;
      }
      
      override public function setTextFormat(param1:TextFormat) : void
      {
         if(isNaN(fontSizeMinimum) || fontScale == 1)
         {
            super.setTextFormat(param1);
            return;
         }
         if(Number(param1.size) < fontSizeMinimum)
         {
            super.setTextFormat(param1);
            return;
         }
         param1.size = Number(param1.size) * fontScale;
         if(param1.size < fontSizeMinimum)
         {
            param1.size = fontSizeMinimum;
         }
         super.setTextFormat(param1);
      }
      
      override public function toString() : String
      {
         return "ggsLanguageCode: " + this.ggsLanguageCode + ", " + super.toString();
      }
   }
}

