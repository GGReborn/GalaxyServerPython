package com.goodgamestudios.language.countries
{
   import com.adobe.utils.StringUtil;
   import com.goodgamestudios.constants.enums.CDN;
   import com.goodgamestudios.language.unicodeRanges.UnicodeRange;
   import com.goodgamestudios.language.unicodeRanges.UnicodeRegistry;
   
   public class AbstractGGSCountry
   {
      
      private var _flashLocaleId:String = "";
      
      private var _ggsCountryCode:String = "";
      
      private var _browserLanguageCodes:Vector.<String> = new Vector.<String>();
      
      private var _flashPlayerLanguageCode:String = "";
      
      private var _ggsLanguageCode:String = "";
      
      private var _utcTimezoneMin:Number = 0;
      
      private var _utcTimezoneMax:Number = 0;
      
      private var _geoIpCodes:Vector.<String> = new Vector.<String>();
      
      private var _cdn:CDN = CDN.None;
      
      private var _useUnicodeRanges:Vector.<UnicodeRange> = new Vector.<UnicodeRange>();
      
      private var _useNonLatinCharset:Boolean;
      
      public function AbstractGGSCountry()
      {
         super();
         this._useUnicodeRanges.push(UnicodeRegistry.BASIC_LATIN);
         this._useUnicodeRanges.push(UnicodeRegistry.LATIN_SUPPLEMENT);
      }
      
      public function usesUnicodeOrd(param1:int) : Boolean
      {
         var _loc3_:UnicodeRange = null;
         var _loc2_:Boolean = false;
         for each(_loc3_ in this._useUnicodeRanges)
         {
            if(param1 >= _loc3_.rangeOffset && param1 <= _loc3_.rangeEnd)
            {
               _loc2_ = true;
            }
         }
         return _loc2_;
      }
      
      public function addBrowserLanguageCodes(param1:String) : void
      {
         var _loc2_:String = null;
         var _loc3_:Array = null;
         var _loc4_:String = null;
         if(param1 != "")
         {
            _loc2_ = param1.substring(1,param1.length - 1);
            _loc3_ = _loc2_.split(",");
            for each(_loc4_ in _loc3_)
            {
               this._browserLanguageCodes.push(StringUtil.trim(_loc4_));
            }
         }
      }
      
      public function addGeoIpCodes(param1:String) : void
      {
         var _loc2_:String = null;
         var _loc3_:Array = null;
         var _loc4_:String = null;
         if(param1 != "")
         {
            _loc2_ = param1.substring(1,param1.length - 1);
            _loc3_ = _loc2_.split(",");
            for each(_loc4_ in _loc3_)
            {
               this._geoIpCodes.push(StringUtil.trim(_loc4_));
            }
         }
      }
      
      public function get useUnicodeRanges() : Vector.<UnicodeRange>
      {
         this._useNonLatinCharset = true;
         return this._useUnicodeRanges;
      }
      
      public function get useNonLatinCharset() : Boolean
      {
         return this._useNonLatinCharset;
      }
      
      public function set useNonLatinCharset(param1:Boolean) : void
      {
         this._useNonLatinCharset = param1;
      }
      
      public function get browserLanguageCodes() : Vector.<String>
      {
         return this._browserLanguageCodes;
      }
      
      public function get flashPlayerLanguageCode() : String
      {
         return this._flashPlayerLanguageCode;
      }
      
      public function set flashPlayerLanguageCode(param1:String) : void
      {
         this._flashPlayerLanguageCode = param1;
      }
      
      public function get ggsLanguageCode() : String
      {
         return this._ggsLanguageCode;
      }
      
      public function set ggsLanguageCode(param1:String) : void
      {
         this._ggsLanguageCode = param1;
         if(this._ggsLanguageCode == "no")
         {
            this._flashLocaleId = "nb-NO";
         }
         else if(this._ggsLanguageCode == "zh")
         {
            this._flashLocaleId = "zh-Hans-CN";
         }
         else
         {
            this._flashLocaleId = this._ggsLanguageCode + "-" + this._ggsCountryCode;
         }
      }
      
      public function get ggsCountryCode() : String
      {
         return this._ggsCountryCode;
      }
      
      public function set ggsCountryCode(param1:String) : void
      {
         this._ggsCountryCode = param1;
      }
      
      public function get utcTimezoneMin() : Number
      {
         return this._utcTimezoneMin;
      }
      
      public function set utcTimezoneMin(param1:Number) : void
      {
         this._utcTimezoneMin = param1;
      }
      
      public function get utcTimezoneMax() : Number
      {
         return this._utcTimezoneMax;
      }
      
      public function set utcTimezoneMax(param1:Number) : void
      {
         this._utcTimezoneMax = param1;
      }
      
      public function get geoIpCodes() : Vector.<String>
      {
         return this._geoIpCodes;
      }
      
      public function get isLanguageWrittenRightToLeft() : Boolean
      {
         return this._ggsLanguageCode == "ar";
      }
      
      public function toString() : String
      {
         return "ggsCountryCode: \'" + this.ggsCountryCode + "\', ggsLangCode: \'" + this._ggsLanguageCode + "\', flashLangCode: \'" + this._flashPlayerLanguageCode + "\', browserLangCodes: \'" + this._browserLanguageCodes + "\', geoIpCodes: \'" + this._geoIpCodes + "\', timeZoneOffset " + (isNaN(this._utcTimezoneMin) ? "NA" : "from " + this._utcTimezoneMin + " to " + this._utcTimezoneMax) + ", unicodeRanges: \'" + this._useUnicodeRanges + "\'";
      }
      
      public function get cdn() : CDN
      {
         return this._cdn;
      }
      
      public function set cdn(param1:CDN) : void
      {
         this._cdn = param1;
      }
      
      public function get flashLocaleId() : String
      {
         return this._flashLocaleId;
      }
      
      public function set flashLocaleId(param1:String) : void
      {
         this._flashLocaleId = param1;
      }
   }
}

