package com.goodgamestudios.language.countryMapper
{
   import com.goodgamestudios.language.countries.AbstractGGSCountry;
   import com.goodgamestudios.language.countries.GGSCountryCodes;
   import com.goodgamestudios.language.unicodeRanges.UnicodeScoreMap;
   import org.osflash.signals.Signal;
   
   public final class GGSCountryController
   {
      
      private static var _instance:GGSCountryController;
      
      private var _countriesInitialized:Signal = new Signal();
      
      private var _newCountrySelected:Signal = new Signal(AbstractGGSCountry);
      
      private var _allCountries:Vector.<AbstractGGSCountry> = new Vector.<AbstractGGSCountry>();
      
      private var _activeCountries:Vector.<String> = new Vector.<String>();
      
      private var _availableCountries:Vector.<AbstractGGSCountry> = new Vector.<AbstractGGSCountry>();
      
      private var _currentCountry:AbstractGGSCountry;
      
      private var _selectedLanguageCode:String;
      
      private var _selectedCountryCode:String;
      
      private var _languageIdentifierType:int;
      
      private var _defaultCountry:AbstractGGSCountry;
      
      public function GGSCountryController()
      {
         super();
         this._defaultCountry = this.getDefaultCountry();
         if(_instance)
         {
            throw new Error("Calling constructor not allowed! Use getInstance instead.");
         }
      }
      
      public static function get instance() : GGSCountryController
      {
         if(!_instance)
         {
            _instance = new GGSCountryController();
         }
         return _instance;
      }
      
      public function get allCountries() : Vector.<AbstractGGSCountry>
      {
         return this._allCountries;
      }
      
      public function get availableCountries() : Vector.<AbstractGGSCountry>
      {
         return this._availableCountries;
      }
      
      public function get currentCountry() : AbstractGGSCountry
      {
         return this._currentCountry;
      }
      
      public function set currentCountry(param1:AbstractGGSCountry) : void
      {
         this._currentCountry = param1;
         this._selectedCountryCode = this._currentCountry.ggsCountryCode;
      }
      
      public function set selectedCountry(param1:String) : void
      {
         var _loc2_:String = this._selectedCountryCode;
         var _loc3_:AbstractGGSCountry = this.getAvailableCountryByCountryCode(param1);
         if(_loc3_ != null)
         {
            this.currentCountry = _loc3_;
         }
         else
         {
            this.currentCountry = this.getDefaultCountry();
         }
         if(_loc2_ != param1)
         {
            this._newCountrySelected.dispatch(this.currentCountry);
         }
      }
      
      public function setSelectedLanguage(param1:String, param2:int) : void
      {
         this._selectedLanguageCode = param1;
         this._languageIdentifierType = param2;
      }
      
      public function initActiveCountries(param1:Vector.<String>) : void
      {
         if(param1.indexOf(this.getDefaultCountry().ggsCountryCode) == -1)
         {
            param1.push(this.getDefaultCountry().ggsCountryCode);
         }
         this._activeCountries = param1.concat();
      }
      
      public function initAvailableCountries(param1:Vector.<AbstractGGSCountry>) : void
      {
         this._allCountries = param1;
         this._countriesInitialized.dispatch();
      }
      
      public function filterAvailableCountries() : void
      {
         var _loc2_:String = null;
         var _loc3_:AbstractGGSCountry = null;
         var _loc1_:Vector.<AbstractGGSCountry> = new Vector.<AbstractGGSCountry>();
         if(this._allCountries && this._allCountries.length > 0 && this._activeCountries && this._activeCountries.length > 0)
         {
            for each(_loc2_ in this._activeCountries)
            {
               _loc2_ = _loc2_.toLowerCase();
               for each(_loc3_ in this._allCountries)
               {
                  if(_loc3_.ggsCountryCode.toLowerCase() == _loc2_)
                  {
                     _loc1_.push(_loc3_);
                  }
               }
            }
         }
         this._availableCountries = _loc1_;
      }
      
      public function isCountryForCountryCodeAvailable(param1:String, param2:Boolean = true) : Boolean
      {
         var _loc4_:AbstractGGSCountry = null;
         var _loc3_:Vector.<AbstractGGSCountry> = param2 ? this._availableCountries : this._allCountries;
         param1 = param1.toLowerCase();
         for each(_loc4_ in _loc3_)
         {
            if(_loc4_.ggsCountryCode.toLowerCase() == param1)
            {
               return true;
            }
         }
         return false;
      }
      
      public function getAvailableCountryByCountryCode(param1:String) : AbstractGGSCountry
      {
         var _loc2_:AbstractGGSCountry = null;
         param1 = param1.toLowerCase();
         for each(_loc2_ in this._availableCountries)
         {
            if(_loc2_.ggsCountryCode.toLowerCase() == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function isCountryWithBrowserLanguageAvailable(param1:String, param2:Boolean = true) : Boolean
      {
         var _loc4_:AbstractGGSCountry = null;
         var _loc5_:String = null;
         if(!param1 || param1 == "")
         {
            return false;
         }
         var _loc3_:Vector.<AbstractGGSCountry> = param2 ? this._availableCountries : this._allCountries;
         param1 = param1.toLowerCase();
         for each(_loc4_ in _loc3_)
         {
            for each(_loc5_ in _loc4_.browserLanguageCodes)
            {
               if(_loc5_.toLowerCase() == param1)
               {
                  return true;
               }
            }
         }
         return false;
      }
      
      public function getDefaultCountry() : AbstractGGSCountry
      {
         if(!this._defaultCountry)
         {
            this._defaultCountry = new AbstractGGSCountry();
            this._defaultCountry.ggsCountryCode = GGSCountryCodes.INTERNATIONAL;
            this._defaultCountry.ggsLanguageCode = "en";
            this._defaultCountry.utcTimezoneMin = Number.NaN;
            this._defaultCountry.utcTimezoneMax = Number.NaN;
         }
         return this._defaultCountry;
      }
      
      public function set defaultCountry(param1:AbstractGGSCountry) : void
      {
         this._defaultCountry = param1;
      }
      
      public function getLangIdByUnicodeRange(param1:String) : String
      {
         var _loc3_:int = 0;
         var _loc6_:AbstractGGSCountry = null;
         var _loc2_:UnicodeScoreMap = new UnicodeScoreMap();
         var _loc4_:int = 0;
         while(_loc4_ < param1.length)
         {
            _loc3_ = int(param1.charCodeAt(_loc4_));
            for each(_loc6_ in this._availableCountries)
            {
               if(_loc6_.usesUnicodeOrd(_loc3_))
               {
                  _loc2_.addOrIncrease(_loc6_);
               }
            }
            _loc4_++;
         }
         var _loc5_:AbstractGGSCountry = _loc2_.winnerCountry;
         _loc2_.destroy();
         if(_loc5_)
         {
            return _loc5_.ggsCountryCode;
         }
         return null;
      }
      
      public function get countriesInitialized() : Signal
      {
         return this._countriesInitialized;
      }
      
      public function get newCountrySelected() : Signal
      {
         return this._newCountrySelected;
      }
      
      public function get selectedLanguageCode() : String
      {
         return this._selectedLanguageCode;
      }
      
      public function get activeCountries() : Vector.<String>
      {
         return this._activeCountries;
      }
      
      public function set activeCountries(param1:Vector.<String>) : void
      {
         this._activeCountries = param1;
      }
   }
}

