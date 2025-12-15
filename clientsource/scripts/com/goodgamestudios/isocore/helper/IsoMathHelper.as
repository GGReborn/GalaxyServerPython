package com.goodgamestudios.isocore.helper
{
   import flash.geom.Point;
   
   public class IsoMathHelper
   {
      
      public function IsoMathHelper()
      {
         super();
      }
      
      public static function gridPosToPixelPos(param1:Point, param2:int) : Point
      {
         return new Point((param1.x - param1.y) * param2,(param1.x + param1.y) * param2 / 2);
      }
   }
}

