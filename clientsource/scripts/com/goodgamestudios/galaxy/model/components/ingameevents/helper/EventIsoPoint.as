package com.goodgamestudios.galaxy.model.components.ingameevents.helper
{
   import flash.geom.Point;
   
   public class EventIsoPoint
   {
      
      public var isoPos:Point;
      
      public var isHorizontal:Boolean;
      
      public function EventIsoPoint()
      {
         super();
      }
      
      public function get points() : Vector.<Point>
      {
         var _loc1_:Vector.<Point> = new Vector.<Point>();
         var _loc2_:Point = this.isHorizontal ? new Point(this.isoPos.x,this.isoPos.y - 1) : new Point(this.isoPos.x - 1,this.isoPos.y);
         var _loc3_:Point = this.isHorizontal ? new Point(this.isoPos.x,this.isoPos + 1) : new Point(this.isoPos.x + 1,this.isoPos.y);
         _loc1_.push(this.isoPos,_loc2_,_loc3_);
         return _loc1_;
      }
   }
}

