package com.goodgamestudios.basic
{
   public interface IVersionInformation
   {
      
      function get versionNumberItemXMLString() : String;
      
      function get versionNumberLanguageXMLString() : String;
      
      function get versionText() : String;
      
      function get buildNumberGame() : String;
      
      function get versionNumberGame() : String;
      
      function get buildNumberServer() : int;
      
      function set buildNumberServer(param1:int) : void;
      
      function get basicVersionNumberItemsXML() : String;
      
      function get basicVersionNumberLanguageXML() : int;
      
      function get itemXmlVersion() : int;
      
      function set itemXmlVersion(param1:int) : void;
      
      function get languageXmlVersion() : int;
      
      function set languageXmlVersion(param1:int) : void;
   }
}

