package com.goodgamestudios.textfield.tlf
{
   import flash.text.TextFormatAlign;
   
   public class TLFFormatUtil
   {
      
      public function TLFFormatUtil()
      {
         super();
      }
      
      public static function convertTextFormatAlignToTLFTextAlign(param1:String) : String
      {
         var _loc2_:String = null;
         switch(param1)
         {
            case TextFormatAlign.CENTER:
               _loc2_ = TextFormatAlign.CENTER;
               break;
            case TextFormatAlign.JUSTIFY:
               _loc2_ = TextFormatAlign.JUSTIFY;
               break;
            case TextFormatAlign.LEFT:
               _loc2_ = TextFormatAlign.LEFT;
               break;
            case TextFormatAlign.RIGHT:
               _loc2_ = TextFormatAlign.RIGHT;
               break;
            default:
               _loc2_ = TextFormatAlign.LEFT;
         }
         return _loc2_;
      }
   }
}

