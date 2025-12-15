package com.goodgamestudios.textfield.textfield.composer
{
   import com.goodgamestudios.language.countryMapper.GGSCountryController;
   import com.goodgamestudios.textfield.textfield.ITextComposer;
   import com.goodgamestudios.textfield.textfield.vo.LocalizationVO;
   import com.goodgamestudios.textfield.textfield.vo.LocalizedNumberVO;
   import flash.globalization.NumberFormatter;
   
   public class BasicTextComposer implements ITextComposer
   {
      
      private var _numberFormatter:NumberFormatter;
      
      private const NUMBER_ABBREVIATION_TRESHOLD:int = 100000;
      
      private var _retrieveTextById:Function;
      
      public function BasicTextComposer(param1:Function = null)
      {
         super();
         this._retrieveTextById = param1;
      }
      
      public function retrieveLocalizedText(param1:LocalizationVO) : String
      {
         var _loc2_:String = null;
         var _loc4_:String = null;
         var _loc5_:String = null;
         if(!(this._retrieveTextById is Function) || !param1.textId || param1.textId == "")
         {
            return "";
         }
         var _loc3_:Array = [];
         if(param1.textReplacements)
         {
            for(_loc4_ in param1.textReplacements)
            {
               if(_loc4_.length > 0)
               {
                  _loc5_ = param1.textReplacements[_loc4_];
                  _loc2_ = this._retrieveTextById(_loc5_,null) as String;
                  if(_loc2_.length == 0)
                  {
                     if(!isNaN(Number(_loc5_)) && _loc5_ != "" && !param1.treatReplacementsAsString)
                     {
                        _loc3_[_loc4_] = this.localizeNumber(Number(_loc5_),param1.groupNumber,GGSCountryController.instance.currentCountry.isLanguageWrittenRightToLeft);
                     }
                     else
                     {
                        _loc3_[_loc4_] = _loc5_;
                     }
                  }
                  else
                  {
                     _loc3_[_loc4_] = _loc2_;
                  }
               }
               else
               {
                  _loc3_[_loc4_] = "";
               }
            }
         }
         if(Boolean(param1.textId) || param1.textId == "")
         {
            _loc2_ = this._retrieveTextById(param1.textId,_loc3_) as String;
            if(_loc2_.length == 0)
            {
               _loc2_ = param1.textId;
            }
         }
         return _loc2_;
      }
      
      public function localizeNumber(param1:Number, param2:Boolean, param3:Boolean = false) : String
      {
         var _loc4_:String = null;
         this._numberFormatter.useGrouping = param2;
         var _loc5_:int = int(param1.toString().substring(param1.toString().indexOf(".") + 1).length);
         if(_loc5_ == param1.toString().length)
         {
            this._numberFormatter.fractionalDigits = 0;
         }
         else
         {
            this._numberFormatter.fractionalDigits = _loc5_;
         }
         var _loc6_:Boolean = param3 && param1 >= this.NUMBER_ABBREVIATION_TRESHOLD;
         if(_loc6_)
         {
            param1 = Math.floor(param1 * 0.001);
            _loc4_ = this._numberFormatter.formatNumber(param1) + this._retrieveTextById("generic_kForThousand");
         }
         else
         {
            _loc4_ = this._numberFormatter.formatNumber(param1);
         }
         return _loc4_ as String;
      }
      
      private function groupNumberLocalized(param1:Number) : String
      {
         var _loc2_:String = param1.toString();
         var _loc3_:String = _loc2_.substring(_loc2_.charAt(0) == "-" ? 1 : 0,_loc2_.indexOf(".") == -1 ? int.MAX_VALUE : Number(_loc2_.indexOf(".")));
         var _loc4_:String = "";
         var _loc5_:int = Math.floor(_loc3_.length / 3);
         var _loc6_:int = 0;
         while(_loc6_ < _loc5_)
         {
            _loc4_ = _loc3_.substr(_loc3_.length - 3,3) + _loc4_;
            _loc3_ = _loc3_.substr(0,_loc3_.length - 3);
            if(_loc3_.length > 0)
            {
               _loc4_ = this._retrieveTextById("generic_decimalseparator") + _loc4_;
            }
            _loc6_++;
         }
         var _loc7_:String = _loc2_.indexOf(".") == -1 ? "" : this._retrieveTextById("generic_comma") + _loc2_.substr(_loc2_.indexOf(".") + 1);
         return (param1 < 0 ? "-" : "") + _loc3_ + _loc4_ + _loc7_;
      }
      
      public function get textByIdMethod() : Function
      {
         return this._retrieveTextById;
      }
      
      public function set textByIdMethod(param1:Function) : void
      {
         this._retrieveTextById = param1;
      }
      
      public function parseBBCodeToFlashHTMLCode(param1:String) : String
      {
         var _loc3_:RegExp = null;
         var _loc4_:RegExp = null;
         var _loc5_:RegExp = null;
         var _loc6_:RegExp = null;
         var _loc7_:RegExp = null;
         var _loc8_:RegExp = null;
         var _loc10_:Array = null;
         var _loc2_:RegExp = /\{color\}/gi;
         param1 = param1.replace(_loc2_,"#0066CC");
         _loc3_ = /\[i\](.*?)\[\/i\]/gi;
         _loc4_ = /\[u\](.*?)\[\/u\]/gi;
         _loc5_ = /\[url=(.*?)\](.*?)\[\/url\]/gi;
         _loc6_ = /\[color=(.*?)\](.*?)\[\/color\]/gi;
         _loc7_ = /\[size=(.*?)\](.*?)\[\/size\]/gi;
         _loc8_ = /\[font=(.*?)\](.*?)\[\/font\]/gi;
         var _loc9_:Array = new Array(_loc3_,_loc4_,_loc5_,_loc6_,_loc7_,_loc8_);
         if(!GGSCountryController.instance.currentCountry.isLanguageWrittenRightToLeft)
         {
            _loc10_ = new Array("<i>$1</i>","<u>$1</u>","<a href=\'event:$1\'>$2</a>","<font color=\'$1\'>$2</font>","<font size=\'$1\'>$2</font>","<font face=\'$1\'>$2</font>");
         }
         else
         {
            _loc10_ = new Array("<i>$1</i>","<u>$1</u>","<a href=\'event:$1\'>$2</a>","<font color=\'$1\'>$2</font>","<font size=\'$1\'>$2</font>","$2");
         }
         var _loc11_:int = 0;
         while(_loc11_ < _loc9_.length)
         {
            param1 = param1.replace(_loc9_[_loc11_],_loc10_[_loc11_]);
            _loc11_++;
         }
         return "<p>" + param1 + "</p>";
      }
      
      public function parseGGSLinksToFlashHTMLTextLinks(param1:String) : String
      {
         var _loc2_:Array = param1.split("<");
         var _loc3_:Boolean = false;
         var _loc4_:* = "<p>";
         var _loc5_:uint = 0;
         while(_loc5_ < _loc2_.length)
         {
            if(_loc3_)
            {
               _loc4_ += this.createLinkElement(_loc2_[_loc5_]);
               _loc3_ = false;
            }
            else
            {
               _loc4_ += String(_loc2_[_loc5_]);
               _loc3_ = true;
            }
            _loc5_++;
         }
         _loc4_ += "</p>";
         var _loc6_:RegExp = /\n/g;
         var _loc7_:String = "<br>";
         return _loc4_.replace(_loc6_,_loc7_);
      }
      
      private function createLinkElement(param1:String) : String
      {
         var _loc3_:uint = 0;
         var _loc2_:String = "";
         while(_loc3_ < param1.length)
         {
            if(isNaN(Number(param1.substr(_loc3_,1))))
            {
               break;
            }
            _loc2_ += param1.substr(_loc3_,1);
            _loc3_++;
         }
         var _loc4_:String = param1.substr(_loc2_.length);
         return "<a href=\"event:" + _loc2_ + "\">" + _loc4_ + "</a>";
      }
      
      public function retrieveLocalizedNumber(param1:LocalizedNumberVO) : String
      {
         return this.localizeNumber(param1.numberValue,true,param1.useKiloAbbreviationForLargeNumbers);
      }
      
      private function applyEasternArabicNumerals(param1:String) : String
      {
         var _loc6_:int = 0;
         var _loc2_:Array = ["0","1","2","3","4","5","6","7","8","9"];
         var _loc3_:Array = ["٠","١","٢","٣","٤","٥","٦","٧","٨","۹"];
         var _loc4_:String = "";
         var _loc5_:int = 0;
         while(_loc5_ < param1.length)
         {
            _loc6_ = int(_loc2_.indexOf(param1.charAt(_loc5_)));
            _loc4_ += _loc6_ != -1 ? _loc3_[_loc6_] : "";
            _loc5_++;
         }
         return _loc4_;
      }
      
      public function setNumberFormatter(param1:String) : void
      {
         this._numberFormatter = new NumberFormatter(param1);
         this._numberFormatter.digitsType = 48;
      }
   }
}

