package com.goodgamestudios.stringhelper
{
   import com.goodgamestudios.language.countryMapper.GGSCountryController;
   import com.goodgamestudios.textfield.textfield.constants.UnicodeControlCharacters;
   
   public class NumberStringHelper
   {
      
      public function NumberStringHelper()
      {
         super();
      }
      
      public static function groupString(param1:Number, param2:Function) : String
      {
         var _loc3_:String = param1.toString().substring(param1.toString().charAt(0) == "-" ? 1 : 0,param1.toString().indexOf(".") == -1 ? int.MAX_VALUE : Number(param1.toString().indexOf(".")));
         var _loc4_:int = Math.floor(_loc3_.length / 3);
         var _loc5_:String = "";
         var _loc6_:String = param2("generic_decimalseparator");
         if(_loc6_ == "_" || _loc6_ == "_|")
         {
            _loc6_ = " ";
         }
         var _loc7_:int = 0;
         while(_loc7_ < _loc4_)
         {
            _loc5_ = _loc3_.substr(_loc3_.length - 3,3) + _loc5_;
            _loc3_ = _loc3_.substr(0,_loc3_.length - 3);
            if(_loc3_.length > 0)
            {
               _loc5_ = _loc6_ + _loc5_;
            }
            _loc7_++;
         }
         if(GGSCountryController.instance.currentCountry.isLanguageWrittenRightToLeft)
         {
            _loc3_ = UnicodeControlCharacters.LEFT_TO_RIGHT_EMBEDDING + _loc3_ + UnicodeControlCharacters.POP_DIRECTIONAL_FORMATTING;
         }
         var _loc8_:String = param1.toString().indexOf(".") == -1 ? "" : param2("generic_comma") + param1.toString().substr(param1.toString().indexOf(".") + 1);
         return (param1 < 0 ? "-" : "") + _loc3_ + _loc5_ + _loc8_;
      }
   }
}

