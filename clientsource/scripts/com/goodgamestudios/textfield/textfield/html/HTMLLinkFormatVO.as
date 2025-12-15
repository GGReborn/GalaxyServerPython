package com.goodgamestudios.textfield.textfield.html
{
   public class HTMLLinkFormatVO
   {
      
      public var color:Object;
      
      public var textDecoration:String = "none";
      
      public function HTMLLinkFormatVO(param1:Object, param2:String = "underline")
      {
         super();
         this.color = param1;
         this.textDecoration = param2;
      }
   }
}

