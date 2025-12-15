package com.goodgamestudios.textfield.textfield.vo
{
   public class LocalizedNumberVO extends AbstractTextContentVO
   {
      
      public static const NAME:String = "LocalizedNumberVO";
      
      private var _numberValue:Number;
      
      private var _useKiloAbbreviationForLargeNumbers:Boolean;
      
      public function LocalizedNumberVO(param1:Number, param2:Boolean = false)
      {
         super();
         this._numberValue = param1;
         this._useKiloAbbreviationForLargeNumbers = param2;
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
      
      public function get useKiloAbbreviationForLargeNumbers() : Boolean
      {
         return this._useKiloAbbreviationForLargeNumbers;
      }
      
      public function set useKiloAbbreviationForLargeNumbers(param1:Boolean) : void
      {
         this._useKiloAbbreviationForLargeNumbers = param1;
         propertyChanged.dispatch();
      }
      
      override public function toString() : String
      {
         return NAME + ", numberValue: " + this._numberValue + ", useKiloAbbreviationForLargeNumbers: " + this._useKiloAbbreviationForLargeNumbers;
      }
   }
}

