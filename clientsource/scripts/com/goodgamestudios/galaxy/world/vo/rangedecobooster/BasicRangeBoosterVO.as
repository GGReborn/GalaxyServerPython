package com.goodgamestudios.galaxy.world.vo.rangedecobooster
{
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   
   public class BasicRangeBoosterVO extends GalaxyWorldObjectVO
   {
      
      public static const GROUP:String = "RangeBooster";
      
      public var boostRange:Number;
      
      public var boostValue:Number;
      
      public var buildingWidth:int;
      
      public function BasicRangeBoosterVO()
      {
         super();
         height = 1;
         width = 1;
         type = "";
         group = GROUP;
         name = "Basic";
      }
   }
}

