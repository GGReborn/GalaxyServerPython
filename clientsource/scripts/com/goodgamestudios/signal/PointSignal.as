package com.goodgamestudios.signal
{
   import flash.geom.Point;
   
   public class PointSignal extends GoodgameSignal
   {
      
      public function PointSignal()
      {
         super(Point);
      }
      
      public function signal(param1:Point) : void
      {
         super.dispatch(param1);
      }
   }
}

