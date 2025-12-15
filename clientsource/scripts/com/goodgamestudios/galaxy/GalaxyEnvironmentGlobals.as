package com.goodgamestudios.galaxy
{
   import com.goodgamestudios.basic.BasicEnvironmentGlobals;
   import com.goodgamestudios.basic.IEnvironmentGlobals;
   import com.goodgamestudios.galaxy.version.GalaxyGameVersion;
   import com.goodgamestudios.utils.DictionaryUtil;
   
   public class GalaxyEnvironmentGlobals extends BasicEnvironmentGlobals implements IEnvironmentGlobals
   {
      
      public function GalaxyEnvironmentGlobals()
      {
         super();
      }
      
      public function get itemXMLUrl() : String
      {
         return baseURL + "/config/" + "items_v" + versionNumberItemsXML + "." + zipSuffix;
      }
      
      override public function get availableLanguages() : Array
      {
         var _loc2_:String = null;
         var _loc1_:Array = [];
         for each(_loc2_ in DictionaryUtil.getKeys(langVersionDict))
         {
            _loc1_.push(_loc2_);
         }
         return _loc1_;
      }
      
      override public function get gameId() : int
      {
         return 14;
      }
      
      override public function get gameTitle() : String
      {
         return "Galaxy";
      }
      
      override public function get buildNumberGame() : String
      {
         return GalaxyGameVersion.BUILD_NUMBER.toString();
      }
      
      override public function get versionNumberGame() : String
      {
         return GalaxyGameVersion.VERSION.toString();
      }
      
      override public function get versionDateGame() : String
      {
         return GalaxyGameVersion.DATE;
      }
      
      override public function get numOfItemLibs() : int
      {
         return 0;
      }
      
      override public function get versionPropertiesUrl() : String
      {
         return baseURL + "/ItemsVersion.properties";
      }
      
      override public function get analyticsTrackingPath() : String
      {
         return "/goodgameGalaxy";
      }
      
      override public function get isLoggingActive() : Boolean
      {
         return true;
      }
      
      override public function get useABTest() : Boolean
      {
         return false;
      }
      
      override public function get showLoadingText() : Boolean
      {
         return true;
      }
      
      override public function get versionText() : String
      {
         return "V" + this.versionNumberGame + " B" + this.buildNumberGame + (buildNumberServer != 0 ? " S" + buildNumberServer : "") + " iXML " + itemXmlVersion;
      }
      
      override public function get useAutoLogin() : Boolean
      {
         return true;
      }
      
      override public function get useLegacyFontManagement() : Boolean
      {
         return false;
      }
      
      override public function get useShortPaymentHashValidity() : Boolean
      {
         return true;
      }
   }
}

