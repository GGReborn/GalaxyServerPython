package com.goodgamestudios.textfield
{
   import flash.text.TextField;
   import flash.text.TextFormat;
   
   public class FontConfigVO
   {
      
      public static var DEBUG:Boolean;
      
      public static const FONT_STYLE_REGULAR:int = 0;
      
      public static const FONT_STYLE_BOLD:int = 1;
      
      public var debugColor:Number = 65450;
      
      public var fontName:String;
      
      public var fontStyle:int = 0;
      
      public var fontScale:Number = 1;
      
      public var fontSizeMinimum:Number;
      
      public var yOffset:Number = 0;
      
      private var _y:Number;
      
      private var _yPosOriginal:Number;
      
      protected var _textFormat:TextFormat;
      
      public var visible:Boolean;
      
      public function FontConfigVO()
      {
         super();
      }
      
      public function initalize(param1:TextField) : void
      {
         this.fontName = param1.defaultTextFormat.font;
         this.yPosOriginal = param1.y;
         this.setTextFormat(param1.defaultTextFormat);
         this.visible = param1.visible;
      }
      
      public function applyYOffsetToOriginalPosition() : void
      {
         this._y = this._yPosOriginal + this.yOffset;
      }
      
      public function setTextFormat(param1:TextFormat) : void
      {
         this._textFormat = param1;
         this._textFormat.font = this.fontName;
         if(DEBUG)
         {
            this._textFormat.color = this.debugColor;
         }
      }
      
      public function get textFormat() : TextFormat
      {
         return this._textFormat;
      }
      
      public function toString() : String
      {
         return "fontName: " + this.fontName + ", yOffset: " + this.yOffset + ", textFormat.font: " + this._textFormat.font + ", y: " + this._y + ", yPosOriginal: " + this._yPosOriginal + ", fontScale: " + this.fontScale + ", format.size: " + this._textFormat.size;
      }
      
      public function get y() : Number
      {
         return this._y;
      }
      
      public function set yPosOriginal(param1:Number) : void
      {
         this._yPosOriginal = param1;
         this._y = this._yPosOriginal;
      }
      
      public function set y(param1:Number) : void
      {
         this._y = param1;
      }
      
      public function clone(param1:FontConfigVO) : void
      {
         this._y = param1.y;
         this._yPosOriginal = param1.yPosOriginal;
         this.setTextFormat(TextFormatUtil.cloneTextFormat(param1.textFormat));
         if(this.fontStyle == FONT_STYLE_BOLD)
         {
            this._textFormat.bold = true;
         }
      }
      
      public function get yPosOriginal() : Number
      {
         return this._yPosOriginal;
      }
      
      public function get debug() : Boolean
      {
         return DEBUG;
      }
      
      public function dispose() : void
      {
         this._textFormat = null;
      }
   }
}

