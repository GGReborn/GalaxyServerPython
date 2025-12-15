package com.goodgamestudios.pathfinding
{
   import flash.geom.Rectangle;
   
   public class IntRectangle
   {
      
      public var x:int;
      
      public var y:int;
      
      public var width:int;
      
      public var height:int;
      
      public function IntRectangle(param1:int = 0, param2:int = 0, param3:int = 0, param4:int = 0)
      {
         super();
         this.x = param1;
         this.y = param2;
         this.width = param3;
         this.height = param4;
      }
      
      public static function fromRectangle(param1:Rectangle) : IntRectangle
      {
         return new IntRectangle(param1.x,param1.y,param1.width,param1.height);
      }
      
      public function get bottom() : int
      {
         return this.y + this.height;
      }
      
      public function set bottom(param1:int) : void
      {
         this.height += param1 - this.bottom;
      }
      
      public function get bottomRight() : IntPoint
      {
         return new IntPoint(this.x + this.width,this.y + this.height);
      }
      
      public function set bottomRight(param1:IntPoint) : void
      {
         this.right = param1.x;
         this.bottom = param1.y;
      }
      
      public function get left() : int
      {
         return this.x;
      }
      
      public function set left(param1:int) : void
      {
         this.width -= param1 - this.x;
         this.x = param1;
      }
      
      public function get right() : int
      {
         return this.x + this.width;
      }
      
      public function set right(param1:int) : void
      {
         this.width += param1 - this.right;
      }
      
      public function get size() : IntPoint
      {
         return new IntPoint(this.width,this.height);
      }
      
      public function set size(param1:IntPoint) : void
      {
         this.width = param1.x;
         this.height = param1.y;
      }
      
      public function get top() : int
      {
         return this.y;
      }
      
      public function set top(param1:int) : void
      {
         this.height -= param1 - this.y;
         this.y = param1;
      }
      
      public function get topLeft() : IntPoint
      {
         return new IntPoint(this.x,this.y);
      }
      
      public function set topLeft(param1:IntPoint) : void
      {
         this.left = param1.x;
         this.top = param1.y;
      }
      
      public function get center() : IntPoint
      {
         return new IntPoint(this.left + (this.width >> 1),this.top + (this.height >> 1));
      }
      
      public function clone() : IntRectangle
      {
         return new IntRectangle(this.x,this.y,this.width,this.height);
      }
      
      public function contains(param1:int, param2:int) : Boolean
      {
         return param1 >= this.left && param1 <= this.right && param2 >= this.top && param2 <= this.bottom;
      }
      
      public function containsPoint(param1:IntPoint) : Boolean
      {
         return this.contains(param1.x,param1.y);
      }
      
      public function containsRect(param1:IntRectangle) : Boolean
      {
         return param1.left >= this.left && param1.right <= this.right && param1.top >= this.top && param1.bottom <= this.bottom;
      }
      
      public function equals(param1:IntRectangle) : Boolean
      {
         return param1.x == this.x && param1.y == this.y && param1.width == this.width && param1.height == this.height;
      }
      
      public function intersection(param1:IntRectangle) : IntRectangle
      {
         var _loc2_:IntRectangle = new IntRectangle();
         _loc2_.left = Math.max(this.left,param1.left);
         _loc2_.right = Math.min(this.right,param1.right);
         _loc2_.top = Math.max(this.top,param1.top);
         _loc2_.bottom = Math.min(this.bottom,param1.bottom);
         if(!(_loc2_.left < _loc2_.right && _loc2_.top < _loc2_.bottom))
         {
            _loc2_.setEmpty();
         }
         return _loc2_;
      }
      
      public function intersects(param1:IntRectangle) : Boolean
      {
         return !this.intersection(param1).isEmpty();
      }
      
      public function isEmpty() : Boolean
      {
         return this.width == 0 || this.height == 0;
      }
      
      public function offset(param1:int, param2:int) : void
      {
         this.x += param1;
         this.y += param2;
      }
      
      public function offsetPoint(param1:IntPoint) : void
      {
         this.offset(param1.x,param1.y);
      }
      
      public function setEmpty() : void
      {
         this.x = 0;
         this.y = 0;
         this.width = 0;
         this.height = 0;
      }
      
      public function toString() : String
      {
         return "IntRect (x:" + this.x + ", y:" + this.y + ", width:" + this.width + ", height:" + this.height + ")";
      }
      
      public function union(param1:Rectangle) : IntRectangle
      {
         var _loc2_:IntRectangle = new IntRectangle();
         _loc2_.left = Math.min(this.left,param1.left);
         _loc2_.right = Math.max(this.right,param1.right);
         _loc2_.top = Math.min(this.top,param1.top);
         _loc2_.bottom = Math.max(this.bottom,param1.bottom);
         return _loc2_;
      }
   }
}

