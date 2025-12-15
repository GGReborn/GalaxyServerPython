package com.goodgamestudios.stringhelper
{
   public class StringConverter
   {
      
      public function StringConverter()
      {
         super();
      }
      
      public static function unescapeString(param1:String) : String
      {
         var _loc4_:int = 0;
         var _loc6_:String = null;
         var _loc7_:String = null;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:String = null;
         var _loc2_:* = "";
         var _loc3_:int = 0;
         _loc4_ = 0;
         var _loc5_:int = param1.length;
         do
         {
            _loc3_ = int(param1.indexOf("\\",_loc4_));
            if(_loc3_ < 0)
            {
               _loc2_ += param1.substr(_loc4_);
               break;
            }
            _loc2_ += param1.substr(_loc4_,_loc3_ - _loc4_);
            _loc4_ = _loc3_ + 2;
            _loc6_ = param1.charAt(_loc3_ + 1);
            switch(_loc6_)
            {
               case "\"":
                  _loc2_ += _loc6_;
                  break;
               case "\\":
                  _loc2_ += _loc6_;
                  break;
               case "n":
                  _loc2_ += "\n";
                  break;
               case "r":
                  _loc2_ += "\r";
                  break;
               case "t":
                  _loc2_ += "\t";
                  break;
               case "u":
                  _loc7_ = "";
                  _loc8_ = _loc4_ + 4;
                  if(_loc8_ > _loc5_)
                  {
                     parseError("Unexpected end of input.  Expecting 4 hex digits after \\u.");
                  }
                  _loc9_ = _loc4_;
                  while(_loc9_ < _loc8_)
                  {
                     _loc10_ = param1.charAt(_loc9_);
                     if(!isHexDigit(_loc10_))
                     {
                        parseError("Excepted a hex digit, but found: " + _loc10_);
                     }
                     _loc7_ += _loc10_;
                     _loc9_++;
                  }
                  _loc2_ += String.fromCharCode(parseInt(_loc7_,16));
                  _loc4_ = _loc8_;
                  break;
               case "f":
                  _loc2_ += "\f";
                  break;
               case "/":
                  _loc2_ += "/";
                  break;
               case "b":
                  _loc2_ += "\b";
                  break;
               default:
                  _loc2_ += "\\" + _loc6_;
            }
         }
         while(_loc4_ < _loc5_);
         
         return _loc2_;
      }
      
      private static function isDigit(param1:String) : Boolean
      {
         return param1 >= "0" && param1 <= "9";
      }
      
      private static function isHexDigit(param1:String) : Boolean
      {
         return isDigit(param1) || param1 >= "A" && param1 <= "F" || param1 >= "a" && param1 <= "f";
      }
      
      private static function parseError(param1:String) : void
      {
         throw new Error(param1);
      }
   }
}

