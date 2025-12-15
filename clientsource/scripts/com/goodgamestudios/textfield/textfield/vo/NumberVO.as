package com.goodgamestudios.textfield.textfield.vo
{
   public class NumberVO extends AbstractTextContentVO
   {
      
      public static const NAME:String = "NumberVO";
      
      private var _numberValue:Number;
      
      public function NumberVO(param1:Number)
      {
         super();
         this._numberValue = param1;
      }
      
      public function get numberValue() : Number
      {
         return this._numberValue;
      }
      
      public function set numberValue(param1:Number) : void
      {
         this._numberValue = param1;
         propertyChanged.dispatch();
      }
      
      override public function toString() : String
      {
         return NAME + ", numberValue: " + this._numberValue;
      }
   }
}

