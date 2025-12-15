package com.goodgamestudios.textfield.textfield.vo
{
   public class LocalizationVO extends AbstractTextContentVO
   {
      
      public static const NAME:String = "LocalizationVO";
      
      private var _textId:String;
      
      private var _textReplacements:Object;
      
      private var _groupNumber:Boolean;
      
      private var _treatReplacementsAsString:Boolean;
      
      public function LocalizationVO(param1:String, param2:Object = null, param3:Boolean = true, param4:Boolean = false)
      {
         super();
         this._textId = param1;
         this._textReplacements = param2;
         this._groupNumber = param3;
         this._treatReplacementsAsString = param4;
      }
      
      public function get textId() : String
      {
         return this._textId;
      }
      
      public function set textId(param1:String) : void
      {
         this._textId = param1;
         propertyChanged.dispatch();
      }
      
      public function get textReplacements() : Object
      {
         return this._textReplacements;
      }
      
      public function set textReplacements(param1:Object) : void
      {
         this._textReplacements = param1;
         propertyChanged.dispatch();
      }
      
      public function get groupNumber() : Boolean
      {
         return this._groupNumber;
      }
      
      public function set groupNumber(param1:Boolean) : void
      {
         this._groupNumber = param1;
         propertyChanged.dispatch();
      }
      
      public function get treatReplacementsAsString() : Boolean
      {
         return this._treatReplacementsAsString;
      }
      
      public function set treatReplacementsAsString(param1:Boolean) : void
      {
         this._treatReplacementsAsString = param1;
         propertyChanged.dispatch();
      }
      
      override public function toString() : String
      {
         return NAME + ", textId: " + this._textId + ", textReplacements: " + this._textReplacements + ", groupNumber: " + this._groupNumber + ", treatReplacementsAsString:" + this._treatReplacementsAsString;
      }
   }
}

