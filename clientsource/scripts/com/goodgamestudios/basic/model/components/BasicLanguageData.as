package com.goodgamestudios.basic.model.components
{
   import com.adobe.utils.DictionaryUtil;
   import com.goodgamestudios.basic.EnvGlobalsHandler;
   import com.goodgamestudios.basic.IEnvironmentGlobals;
   import com.goodgamestudios.basic.VersionInformation;
   import com.goodgamestudios.basic.constants.BasicConstants;
   import com.goodgamestudios.basic.error.LanguageError;
   import com.goodgamestudios.basic.event.LanguageDataEvent;
   import com.goodgamestudios.basic.model.BasicModel;
   import com.goodgamestudios.language.countryMapper.GGSCountryController;
   import com.goodgamestudios.stringhelper.StringConverter;
   import com.goodgamestudios.textfield.manager.ILanguageData;
   import com.goodgamestudios.utils.ZipUtil;
   import flash.events.EventDispatcher;
   import flash.net.URLLoaderDataFormat;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   
   public class BasicLanguageData extends EventDispatcher implements ILanguageData
   {
      
      public static const GAME_LANGUAGE_DICTIONARY:String = "gameLanguageDict";
      
      protected var gameLanguageDict:Dictionary;
      
      private var _languageXML:XML;
      
      private var _addPipeToEndOfString:Boolean = true;
      
      private var _languageXMLLoaded:Boolean;
      
      private var versionLanguageXmlInfo:VersionInformation;
      
      public function BasicLanguageData()
      {
         super();
         this.versionLanguageXmlInfo = VersionInformation.versionInstance;
      }
      
      public function checkSingleOrMultiText(param1:int, param2:String, param3:Array = null) : String
      {
         if(param1 == 1)
         {
            return this.getTextById(param2 + "_single",param3);
         }
         return this.getTextById(param2,param3);
      }
      
      public function getTextById(param1:String, param2:Object = null) : String
      {
         var _loc3_:String = null;
         var _loc7_:String = null;
         var _loc8_:String = null;
         var _loc9_:String = null;
         var _loc10_:* = null;
         var _loc11_:String = null;
         if(param1)
         {
            _loc3_ = param1.toLocaleLowerCase();
         }
         var _loc4_:RegExp = /\\n/g;
         var _loc5_:RegExp = /&amp;/g;
         var _loc6_:Dictionary = this.gameLanguageDict;
         if(DictionaryUtil.containsKey(_loc6_,_loc3_))
         {
            _loc7_ = _loc6_[_loc3_];
            for(_loc8_ in param2)
            {
               _loc10_ = "{" + _loc8_ + "}";
               _loc11_ = String(param2[_loc8_]);
               while(_loc11_.indexOf("{") >= 0 || _loc11_.indexOf("}") >= 0)
               {
                  _loc11_ = _loc11_.replace("{","(").replace("}",")");
               }
               while(_loc7_.indexOf(_loc10_) >= 0)
               {
                  _loc7_ = _loc7_.replace(_loc10_,_loc11_);
               }
            }
            _loc9_ = (this.env.isTest || this.env.isLocal) && this.addPipeToEndOfString ? "|" : "";
            _loc7_ = _loc7_.replace(_loc5_,"&");
            return _loc7_.replace(_loc4_,"\n") + _loc9_;
         }
         return "";
      }
      
      protected function insertXMLTextToDict(param1:Dictionary, param2:XML) : void
      {
         var _loc3_:XML = null;
         if(param2.hasComplexContent())
         {
            for each(_loc3_ in param2.children())
            {
               this.insertXMLTextToDict(param1,_loc3_);
            }
         }
         else if(param2.@id != "")
         {
            if(DictionaryUtil.containsKey(param1,String(param2.@id)))
            {
               if(this.env.isTest)
               {
                  throw new LanguageError("ERROR! Double entry in Languagefile, please check the languageXML.");
               }
            }
            else
            {
               param1[String(param2.@id).toLocaleLowerCase()] = StringConverter.unescapeString(param2.@name);
            }
         }
      }
      
      public function getLanguageDictByStructArray(param1:Array) : Dictionary
      {
         var _loc3_:XML = null;
         var _loc4_:String = null;
         var _loc2_:Dictionary = new Dictionary();
         for each(_loc4_ in param1)
         {
            for each(_loc3_ in this.languageXML[_loc4_].children())
            {
               this.insertXMLTextToDict(_loc2_,_loc3_);
            }
         }
         return _loc2_;
      }
      
      public function getLanguageDictByAllXMLChilds() : Dictionary
      {
         var _loc2_:XML = null;
         var _loc3_:XML = null;
         var _loc1_:Dictionary = new Dictionary();
         for each(_loc3_ in this.languageXML.*)
         {
            for each(_loc2_ in _loc3_.children())
            {
               this.insertXMLTextToDict(_loc1_,_loc2_);
            }
         }
         return _loc1_;
      }
      
      private function onXMLLoadComplete() : void
      {
         if(!this._languageXMLLoaded)
         {
            this._languageXMLLoaded = true;
         }
         var _loc1_:ByteArray = ZipUtil.tryUnzip(BasicModel.basicLoaderData.appLoader.getLoaderData(BasicConstants.LANGUAGE_RES_LOADER) as ByteArray);
         this.env.useZipXMLs = _loc1_ != null;
         if(this.env.useZipXMLs)
         {
            this._languageXML = XML(_loc1_);
            this.versionLanguageXmlInfo.parseLanguageXml(this._languageXML);
            this.gameLanguageDict = this.getLanguageDictByAllXMLChilds();
            dispatchEvent(new LanguageDataEvent(LanguageDataEvent.XML_LOAD_COMPLETE));
         }
         else
         {
            this.env.currentCountryLanguageCode = GGSCountryController.instance.currentCountry.ggsLanguageCode;
            BasicModel.basicLoaderData.appLoader.addXMLLoader(BasicConstants.LANGUAGE_RES_LOADER,this.env.languageXMLUrl,URLLoaderDataFormat.BINARY,this.onUncompressedXMLLoadComplete,true);
         }
      }
      
      private function onUncompressedXMLLoadComplete() : void
      {
         this._languageXML = XML(BasicModel.basicLoaderData.appLoader.getLoaderData(BasicConstants.LANGUAGE_RES_LOADER) as ByteArray);
         this.gameLanguageDict = this.getLanguageDictByAllXMLChilds();
         dispatchEvent(new LanguageDataEvent(LanguageDataEvent.XML_LOAD_COMPLETE));
      }
      
      public function loadLanguage() : void
      {
         this.env.currentCountryLanguageCode = GGSCountryController.instance.currentCountry.ggsLanguageCode;
         BasicModel.basicLoaderData.appLoader.addXMLLoader(BasicConstants.LANGUAGE_RES_LOADER,this.env.languageXMLUrl,URLLoaderDataFormat.BINARY,this.onXMLLoadComplete,true);
      }
      
      protected function get env() : IEnvironmentGlobals
      {
         return EnvGlobalsHandler.globals;
      }
      
      protected function get languageXML() : XML
      {
         return this._languageXML;
      }
      
      protected function set languageXML(param1:XML) : void
      {
         this._languageXML = param1;
      }
      
      public function get languageXMLLoaded() : Boolean
      {
         return this._languageXMLLoaded;
      }
      
      public function set languageXMLLoaded(param1:Boolean) : void
      {
         this._languageXMLLoaded = param1;
      }
      
      public function get addPipeToEndOfString() : Boolean
      {
         return this._addPipeToEndOfString;
      }
      
      public function set addPipeToEndOfString(param1:Boolean) : void
      {
         this._addPipeToEndOfString = param1;
      }
   }
}

