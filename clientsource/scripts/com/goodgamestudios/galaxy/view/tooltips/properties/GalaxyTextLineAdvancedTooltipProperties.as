package com.goodgamestudios.galaxy.view.tooltips.properties
{
   import com.goodgamestudios.basic.view.BasicProperties;
   
   public class GalaxyTextLineAdvancedTooltipProperties extends BasicProperties
   {
      
      public var copy:String;
      
      public var copyParams:Array;
      
      public function GalaxyTextLineAdvancedTooltipProperties(param1:String, param2:Array = null)
      {
         super();
         this.copy = param1;
         this.copyParams = param2;
      }
   }
}

