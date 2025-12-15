package com.goodgamestudios.textfield.font
{
   import com.goodgamestudios.textfield.FontConfigVO;
   import com.goodgamestudios.textfield.RuntimeLoadedFontConfigVO;
   
   public class FontConfigUtil
   {
      
      public function FontConfigUtil()
      {
         super();
      }
      
      public static function getDeepCopy(param1:FontConfigVO) : FontConfigVO
      {
         var _loc2_:FontConfigVO = createFontConfigVO(param1);
         _loc2_.fontName = param1.fontName;
         _loc2_.yOffset = param1.yOffset;
         _loc2_.fontStyle = param1.fontStyle;
         _loc2_.fontScale = param1.fontScale;
         _loc2_.fontSizeMinimum = param1.fontSizeMinimum;
         return _loc2_;
      }
      
      private static function createFontConfigVO(param1:FontConfigVO) : FontConfigVO
      {
         if(param1 is RuntimeLoadedFontConfigVO)
         {
            return new RuntimeLoadedFontConfigVO((param1 as RuntimeLoadedFontConfigVO).ggsLanguageCode);
         }
         return new FontConfigVO();
      }
   }
}

