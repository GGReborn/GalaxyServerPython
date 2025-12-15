package com.goodgamestudios.galaxy.view.tooltips.properties
{
   import com.goodgamestudios.basic.view.BasicProperties;
   
   public class GalaxyAdvancedExpansionTooltipProperties extends BasicProperties
   {
      
      public static const RESOURCES_OK:int = 1;
      
      public static const RESOURCES_PREMIUM:int = 2;
      
      public static const RESOURCES_MISSING:int = 3;
      
      public var isUseable:Boolean;
      
      public var neededLevel:int;
      
      public function GalaxyAdvancedExpansionTooltipProperties(param1:String = "", param2:String = "", param3:Object = null)
      {
         super();
      }
   }
}

