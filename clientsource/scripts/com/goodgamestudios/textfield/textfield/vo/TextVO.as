package com.goodgamestudios.textfield.textfield.vo
{
   public class TextVO extends AbstractTextContentVO
   {
      
      public static const NAME:String = "TextVO";
      
      private var _stringValue:String;
      
      public function TextVO(param1:String)
      {
         super();
         this._stringValue = param1;
      }
      
      public function get stringValue() : String
      {
         return this._stringValue;
      }
      
      public function set stringValue(param1:String) : void
      {
         this._stringValue = param1;
         propertyChanged.dispatch();
      }
      
      override public function toString() : String
      {
         return NAME + ", stringValue: " + this._stringValue;
      }
   }
}

