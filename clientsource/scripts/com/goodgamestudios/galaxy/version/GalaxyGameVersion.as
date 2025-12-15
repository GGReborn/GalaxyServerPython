package com.goodgamestudios.galaxy.version
{
   public class GalaxyGameVersion
   {
      
      public static const BUILD_NUMBER:int = 456;
      
      public static const VERSION:String = "0.1";
      
      public static const DATE:String = "201308121215";
      
      public function GalaxyGameVersion()
      {
         super();
      }
      
      public static function get versionText() : String
      {
         return "V" + VERSION + " B" + BUILD_NUMBER;
      }
   }
}

