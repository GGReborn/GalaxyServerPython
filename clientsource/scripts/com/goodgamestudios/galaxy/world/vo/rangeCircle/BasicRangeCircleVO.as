package com.goodgamestudios.galaxy.world.vo.rangeCircle
{
   import com.goodgamestudios.isocore.vo.VisualVO;
   
   public class BasicRangeCircleVO extends VisualVO
   {
      
      public static const GROUP:String = "RangeCircle";
      
      public var range:Number;
      
      public function BasicRangeCircleVO()
      {
         super();
         type = "";
         group = GROUP;
         name = "Basic";
      }
   }
}

