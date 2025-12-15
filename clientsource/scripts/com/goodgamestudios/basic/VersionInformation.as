package com.goodgamestudios.basic
{
   import com.goodgamestudios.basic.version.BasicLanguageVersion;
   import com.goodgamestudios.basic.version.BasicVersions;
   
   public class VersionInformation implements IVersionInformation
   {
      
      private static var _itemXmlVersion:int;
      
      private static var _languageXmlVersion:int;
      
      private static var _versionInstance:VersionInformation;
      
      private static var _buildNumberServer:int;
      
      protected var _additionalItemXMLInfo:String = "";
      
      protected var _additionalLanguageXMLInfo:String = "";
      
      public function VersionInformation()
      {
         super();
      }
      
      public static function get versionInstance() : VersionInformation
      {
         if(!_versionInstance)
         {
            _versionInstance = new VersionInformation();
         }
         return _versionInstance;
      }
      
      final public function parseItemXML(param1:XML) : void
      {
         var _loc2_:XMLList = param1.elements("versionInfo");
         var _loc3_:int = int(_loc2_.child("version").attribute("value"));
         this.itemXmlVersion = _loc3_;
         this.parseAdditionlItemXMLVersionInfo(_loc2_);
      }
      
      final public function parseLanguageXml(param1:XML) : void
      {
         var _loc2_:XMLList = param1.elements("versionInfo");
         var _loc3_:int = int(_loc2_.child("version").attribute("value"));
         this.languageXmlVersion = _loc3_;
         this.parseAdditionellLanguageXMLVersion(_loc2_);
      }
      
      protected function parseAdditionlItemXMLVersionInfo(param1:XMLList) : void
      {
      }
      
      protected function parseAdditionellLanguageXMLVersion(param1:XMLList) : void
      {
      }
      
      public function get itemXmlVersion() : int
      {
         return _itemXmlVersion;
      }
      
      public function set itemXmlVersion(param1:int) : void
      {
         _itemXmlVersion = param1;
      }
      
      public function get languageXmlVersion() : int
      {
         return _languageXmlVersion;
      }
      
      public function set languageXmlVersion(param1:int) : void
      {
         _languageXmlVersion = param1;
      }
      
      final public function get versionNumberItemXMLString() : String
      {
         return this.itemXmlVersion + this._additionalItemXMLInfo;
      }
      
      final public function get versionNumberLanguageXMLString() : String
      {
         return this.itemXmlVersion + this._additionalLanguageXMLInfo;
      }
      
      public function get buildNumberGame() : String
      {
         return null;
      }
      
      public function get versionNumberGame() : String
      {
         return null;
      }
      
      public function get buildNumberServer() : int
      {
         return _buildNumberServer;
      }
      
      public function set buildNumberServer(param1:int) : void
      {
         _buildNumberServer = param1;
      }
      
      public function get basicVersionNumberItemsXML() : String
      {
         return BasicVersions.itemXMLVersion;
      }
      
      public function get basicVersionNumberLanguageXML() : int
      {
         return BasicLanguageVersion.VERSION;
      }
      
      private function get formatVersionNumberGame() : String
      {
         return "V" + this.versionNumberGame;
      }
      
      private function get formatBuildNumberGame() : String
      {
         return " B" + this.buildNumberGame;
      }
      
      private function get formatItemXmlVersionNumber() : String
      {
         return " iXML" + _itemXmlVersion;
      }
      
      private function get formatBuildNumberServer() : String
      {
         return " S" + this.buildNumberServer;
      }
      
      private function get formatLanguageVersionNumber() : String
      {
         return " lXML" + this.languageXmlVersion;
      }
      
      public function get versionText() : String
      {
         return this.formatVersionNumberGame + this.formatBuildNumberGame + (this.buildNumberServer != 0 ? this.formatBuildNumberServer : "") + (_itemXmlVersion != 0 ? this.formatItemXmlVersionNumber : "") + (this.languageXmlVersion != 0 ? this.formatLanguageVersionNumber : "");
      }
   }
}

