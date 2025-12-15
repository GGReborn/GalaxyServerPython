package com.goodgamestudios.textfield
{
   import flash.text.TextFormat;
   
   public class TextFormatUtil
   {
      
      public function TextFormatUtil()
      {
         super();
      }
      
      public static function cloneTextFormat(param1:TextFormat) : TextFormat
      {
         var _loc2_:TextFormat = new TextFormat();
         _loc2_.align = param1.align;
         _loc2_.blockIndent = param1.blockIndent;
         _loc2_.bold = param1.bold;
         _loc2_.bullet = param1.bullet;
         _loc2_.color = param1.color;
         _loc2_.display = param1.display;
         _loc2_.font = param1.font;
         _loc2_.indent = param1.indent;
         _loc2_.indent = param1.indent;
         _loc2_.italic = param1.italic;
         _loc2_.kerning = param1.kerning;
         _loc2_.leading = param1.leading;
         _loc2_.leftMargin = param1.leftMargin;
         _loc2_.letterSpacing = param1.letterSpacing;
         _loc2_.rightMargin = param1.rightMargin;
         _loc2_.size = param1.size;
         _loc2_.tabStops = param1.tabStops;
         _loc2_.target = param1.target;
         _loc2_.underline = param1.underline;
         _loc2_.url = param1.url;
         return _loc2_;
      }
   }
}

