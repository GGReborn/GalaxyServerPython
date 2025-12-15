package com.goodgamestudios.language.countryMapper
{
   import com.goodgamestudios.constants.enums.CDN;
   import com.goodgamestudios.language.countries.AbstractGGSCountry;
   import com.goodgamestudios.language.countries.CountryUnicodeRangeMapper;
   import com.goodgamestudios.net.Base64;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.events.SecurityErrorEvent;
   import flash.events.TimerEvent;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.net.URLRequestMethod;
   import flash.utils.Timer;
   import org.osflash.signals.Signal;
   
   public class CountryDetector
   {
      
      private var _ggsCountryController:GGSCountryController;
      
      private var _countryXML:XML;
      
      private var currentCountryDetectionVO:CountryDetectionVO;
      
      private var _lastDetectedCountry:AbstractGGSCountry;
      
      private var countriesFilteredByLanguage:Vector.<AbstractGGSCountry>;
      
      private var countriesFilteredByLanguageAndTimezone:Vector.<AbstractGGSCountry>;
      
      private const FLASH_LANGUAGE_CODE_UNKNOWN:String = "xu";
      
      private const GEO_IP_SERVER_URL:String = "http://i2c.goodgamestudios.com";
      
      private const GEO_IP_RESPONSE_TIMEOUT:uint = 3000;
      
      private var isWaitingForGeoIpResponse:Boolean;
      
      private var geoIpUrlLoader:URLLoader;
      
      private var geoIpTimeoutTimer:Timer;
      
      private var _countriesLoaded:Signal = new Signal();
      
      private var _countryLoadFailed:Signal = new Signal();
      
      private var _detectionCompleted:Signal = new Signal(AbstractGGSCountry);
      
      public function CountryDetector()
      {
         super();
         this._ggsCountryController = GGSCountryController.instance;
      }
      
      private static function filterCountryListByLanguage(param1:Vector.<AbstractGGSCountry>, param2:String, param3:int) : Vector.<AbstractGGSCountry>
      {
         var _loc4_:AbstractGGSCountry = null;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc5_:Vector.<AbstractGGSCountry> = new Vector.<AbstractGGSCountry>();
         switch(param3)
         {
            case LanguageIdentifierType.BROWSER_LANGUAGE:
               for each(_loc4_ in param1)
               {
                  _loc6_ = int(_loc4_.browserLanguageCodes.length);
                  _loc7_ = 0;
                  while(_loc7_ < _loc6_)
                  {
                     if(_loc4_.browserLanguageCodes[_loc7_].toLowerCase() == param2.toLowerCase())
                     {
                        _loc5_.push(_loc4_);
                     }
                     _loc7_++;
                  }
               }
               break;
            case LanguageIdentifierType.FLASH_PLAYER_LANGUAGE:
               for each(_loc4_ in param1)
               {
                  if(_loc4_.flashPlayerLanguageCode.toLowerCase() == param2.toLowerCase())
                  {
                     _loc5_.push(_loc4_);
                  }
               }
         }
         return _loc5_;
      }
      
      private static function filterCountryListByTimezone(param1:Vector.<AbstractGGSCountry>, param2:Number) : Vector.<AbstractGGSCountry>
      {
         var _loc4_:AbstractGGSCountry = null;
         var _loc3_:Vector.<AbstractGGSCountry> = new Vector.<AbstractGGSCountry>();
         for each(_loc4_ in param1)
         {
            if(!isNaN(_loc4_.utcTimezoneMin) && _loc4_.utcTimezoneMin <= param2 && _loc4_.utcTimezoneMax >= param2)
            {
               _loc3_.push(_loc4_);
            }
         }
         return _loc3_;
      }
      
      private static function hexStringToBytes(param1:String) : Vector.<uint>
      {
         var _loc2_:Vector.<uint> = new Vector.<uint>();
         while(param1.length >= 2)
         {
            _loc2_.push(uint("0x" + param1.substr(0,2)));
            param1 = param1.substr(2,param1.length - 2);
         }
         return _loc2_;
      }
      
      private static function bytesToAsciiString(param1:Vector.<uint>) : String
      {
         var _loc2_:Array = [];
         var _loc3_:uint = 0;
         while(_loc3_ < param1.length)
         {
            _loc2_.push(String.fromCharCode(param1[_loc3_]));
            _loc3_++;
         }
         return _loc2_.join("");
      }
      
      public function loadCountryXML(param1:String) : void
      {
         var _loc2_:URLRequest = new URLRequest(param1);
         var _loc3_:URLLoader = new URLLoader();
         _loc3_.addEventListener(Event.COMPLETE,this.onCountryXMLLoadingComplete);
         _loc3_.addEventListener(IOErrorEvent.IO_ERROR,this.onCountryXMLIOError);
         _loc3_.addEventListener(SecurityErrorEvent.SECURITY_ERROR,this.onCountryXMLSecurityError);
         _loc3_.load(_loc2_);
      }
      
      private function onCountryXMLLoadingComplete(param1:Event) : void
      {
         var event:Event = param1;
         try
         {
            this._countryXML = XML(URLLoader(event.currentTarget).data);
         }
         catch(e:Error)
         {
            return;
         }
         this.parseCountryXML();
         this._countriesLoaded.dispatch();
      }
      
      private function parseCountryXML() : void
      {
         var _loc2_:XML = null;
         var _loc3_:AbstractGGSCountry = null;
         var _loc1_:Vector.<AbstractGGSCountry> = new Vector.<AbstractGGSCountry>();
         for each(_loc2_ in this._countryXML.children())
         {
            _loc3_ = new AbstractGGSCountry();
            _loc3_.ggsCountryCode = _loc2_.country;
            _loc3_.addBrowserLanguageCodes(_loc2_.browserCodes);
            _loc3_.addGeoIpCodes(_loc2_.geoIpCodes);
            _loc3_.flashPlayerLanguageCode = _loc2_.flashCode;
            _loc3_.ggsLanguageCode = _loc2_.lang;
            _loc3_.utcTimezoneMin = parseFloat(_loc2_.timezoneStart);
            _loc3_.utcTimezoneMax = parseFloat(_loc2_.timezoneEnd);
            CountryUnicodeRangeMapper.instance.addUnicodeRanges(_loc3_);
            _loc3_.cdn = CDN.getByAbbreviation(_loc2_.np);
            _loc1_.push(_loc3_);
         }
         GGSCountryController.instance.initAvailableCountries(_loc1_);
      }
      
      private function onCountryXMLSecurityError(param1:SecurityErrorEvent) : void
      {
         this._countryLoadFailed.dispatch();
      }
      
      private function onCountryXMLIOError(param1:IOErrorEvent) : void
      {
         this._countryLoadFailed.dispatch();
      }
      
      public function detectCountry(param1:CountryDetectionVO) : void
      {
         this.countriesFilteredByLanguage = null;
         this.countriesFilteredByLanguageAndTimezone = null;
         this.currentCountryDetectionVO = param1;
         if(param1.countryByInstance && param1.countryByInstance != "default" && param1.countryByInstance != "")
         {
            this.setDetectedCountry(this.getCountryByCountryCode(param1.countryByInstance));
         }
         else if(Boolean(param1.countryByNetworkCookie) && param1.countryByNetworkCookie != "")
         {
            this.setDetectedCountry(this.getCountryByCountryCode(param1.countryByNetworkCookie));
         }
         else if(GGSCountryController.instance.isCountryForCountryCodeAvailable(param1.countryByFlashvar,!param1.alsoDetectUnavailableCountries))
         {
            this.setDetectedCountry(this.getCountryByCountryCode(param1.countryByFlashvar));
         }
         else if(GGSCountryController.instance.isCountryWithBrowserLanguageAvailable(param1.browserLanguage,!param1.alsoDetectUnavailableCountries))
         {
            this.detectCountryByLanguageAndTimezone(param1.browserLanguage,LanguageIdentifierType.BROWSER_LANGUAGE,param1.timezoneOffset);
         }
         else if(param1.flashplayerLanguage != this.FLASH_LANGUAGE_CODE_UNKNOWN)
         {
            this.detectCountryByLanguageAndTimezone(param1.flashplayerLanguage,LanguageIdentifierType.FLASH_PLAYER_LANGUAGE,param1.timezoneOffset);
         }
         else
         {
            this.requestGeoIp();
         }
      }
      
      private function checkGeoIpCountry(param1:String) : void
      {
         var _loc2_:AbstractGGSCountry = this.getCountryByGeoIpResponse(param1);
         if(_loc2_ != null)
         {
            this.setDetectedCountry(_loc2_);
         }
         else
         {
            this.detectCountryFallback();
         }
      }
      
      private function detectCountryFallback() : void
      {
         this.setDetectedCountry(GGSCountryController.instance.getDefaultCountry());
      }
      
      private function detectCountryByLanguageAndTimezone(param1:String, param2:int, param3:Number) : void
      {
         var _loc4_:Vector.<AbstractGGSCountry> = this.currentCountryDetectionVO.alsoDetectUnavailableCountries ? GGSCountryController.instance.allCountries : GGSCountryController.instance.availableCountries;
         this.countriesFilteredByLanguage = filterCountryListByLanguage(_loc4_,param1,param2);
         switch(this.countriesFilteredByLanguage.length)
         {
            case 0:
               this.requestGeoIp();
               break;
            case 1:
               this.setDetectedCountry(this.countriesFilteredByLanguage[0]);
               break;
            default:
               this.countriesFilteredByLanguageAndTimezone = filterCountryListByTimezone(this.countriesFilteredByLanguage,param3);
               if(this.countriesFilteredByLanguageAndTimezone.length == 1)
               {
                  this.setDetectedCountry(this.countriesFilteredByLanguageAndTimezone[0]);
                  break;
               }
               this.requestGeoIp();
         }
      }
      
      private function setDetectedCountry(param1:AbstractGGSCountry) : void
      {
         this._lastDetectedCountry = param1;
         this._detectionCompleted.dispatch(param1);
      }
      
      private function requestGeoIp() : void
      {
         var _loc1_:URLRequest = null;
         if(this.currentCountryDetectionVO.fakeGeoIpResponse != null)
         {
            this.checkGeoIpCountry(this.currentCountryDetectionVO.fakeGeoIpResponse);
         }
         else
         {
            if(this.geoIpUrlLoader == null)
            {
               this.geoIpUrlLoader = new URLLoader();
            }
            _loc1_ = new URLRequest(this.GEO_IP_SERVER_URL);
            _loc1_.method = URLRequestMethod.GET;
            this.geoIpUrlLoader.addEventListener(Event.COMPLETE,this.onGeoIpResponse);
            this.geoIpUrlLoader.addEventListener(IOErrorEvent.IO_ERROR,this.onGeoIpFailure);
            this.geoIpUrlLoader.addEventListener(SecurityErrorEvent.SECURITY_ERROR,this.onGeoIpFailure);
            this.geoIpUrlLoader.load(_loc1_);
            if(this.geoIpTimeoutTimer == null)
            {
               this.geoIpTimeoutTimer = new Timer(this.GEO_IP_RESPONSE_TIMEOUT,1);
            }
            this.geoIpTimeoutTimer.addEventListener(TimerEvent.TIMER,this.onGeoIpFailure);
            this.geoIpTimeoutTimer.start();
            this.isWaitingForGeoIpResponse = true;
         }
      }
      
      private function onGeoIpResponse(param1:Event) : void
      {
         var _loc2_:URLLoader = URLLoader(param1.target);
         var _loc3_:String = _loc2_.data as String;
         var _loc4_:String = Base64.decode(bytesToAsciiString(hexStringToBytes(_loc3_)));
         this.checkGeoIpCountry(_loc4_);
         if(this.geoIpTimeoutTimer != null)
         {
            this.geoIpTimeoutTimer.removeEventListener(TimerEvent.TIMER,this.onGeoIpFailure);
         }
         this.removeLoaderListeners();
         this.isWaitingForGeoIpResponse = false;
      }
      
      private function onGeoIpFailure(param1:Event) : void
      {
         if(this.isWaitingForGeoIpResponse)
         {
            this.detectCountryFallback();
            if(this.geoIpTimeoutTimer != null)
            {
               this.geoIpTimeoutTimer.removeEventListener(TimerEvent.TIMER,this.onGeoIpFailure);
            }
            this.removeLoaderListeners();
            this.isWaitingForGeoIpResponse = false;
         }
      }
      
      private function removeLoaderListeners() : void
      {
         if(this.geoIpUrlLoader != null)
         {
            this.geoIpUrlLoader.removeEventListener(Event.COMPLETE,this.onGeoIpResponse);
            this.geoIpUrlLoader.removeEventListener(IOErrorEvent.IO_ERROR,this.onGeoIpFailure);
            this.geoIpUrlLoader.removeEventListener(SecurityErrorEvent.SECURITY_ERROR,this.onGeoIpFailure);
         }
      }
      
      private function getCountryByCountryCode(param1:String) : AbstractGGSCountry
      {
         var _loc3_:AbstractGGSCountry = null;
         param1 = param1.toLowerCase();
         var _loc2_:Vector.<AbstractGGSCountry> = this.currentCountryDetectionVO.alsoDetectUnavailableCountries ? GGSCountryController.instance.allCountries : GGSCountryController.instance.availableCountries;
         for each(_loc3_ in _loc2_)
         {
            if(_loc3_.ggsCountryCode.toLowerCase() == param1)
            {
               return _loc3_;
            }
         }
         return this.provideFallBackCountry();
      }
      
      private function getCountryByGeoIpResponse(param1:String) : AbstractGGSCountry
      {
         var _loc3_:AbstractGGSCountry = null;
         var _loc2_:Vector.<AbstractGGSCountry> = this.currentCountryDetectionVO.alsoDetectUnavailableCountries ? GGSCountryController.instance.allCountries : GGSCountryController.instance.availableCountries;
         for each(_loc3_ in _loc2_)
         {
            if(_loc3_.geoIpCodes.indexOf(param1) != -1)
            {
               return _loc3_;
            }
         }
         return this.provideFallBackCountry();
      }
      
      private function provideFallBackCountry() : AbstractGGSCountry
      {
         return GGSCountryController.instance.getDefaultCountry();
      }
      
      public function get detectionCompleted() : Signal
      {
         return this._detectionCompleted;
      }
      
      public function get countriesLoaded() : Signal
      {
         return this._countriesLoaded;
      }
      
      public function get countryLoadFailed() : Signal
      {
         return this._countryLoadFailed;
      }
      
      public function get lastDetectedCountry() : AbstractGGSCountry
      {
         return this._lastDetectedCountry;
      }
      
      public function set lastDetectedCountry(param1:AbstractGGSCountry) : void
      {
         this._lastDetectedCountry = param1;
      }
   }
}

