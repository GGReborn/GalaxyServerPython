package com.goodgamestudios.isocore.vo
{
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class IsoObjectVO extends VisualVO
   {
      
      public var rotationType:int = 1;
      
      protected var _isoRotation:int = 0;
      
      protected var _x2:int;
      
      protected var _y2:int;
      
      protected var _height:int = 1;
      
      protected var _width:int = 1;
      
      protected var _movable:Boolean = false;
      
      protected var _walkable:Boolean = true;
      
      protected var _isInGroup:Boolean = false;
      
      public var wasOnMap:Boolean = false;
      
      public var deltaDepth:Number = 0;
      
      public function IsoObjectVO()
      {
         super();
      }
      
      override public function fillFromParamXML(param1:XML) : void
      {
         super.fillFromParamXML(param1);
         this._walkable = Boolean(parseInt(param1.attribute("walkable")));
         this.rotationType = parseInt(param1.attribute("rotateType"));
         this._width = param1.attribute("width");
         this._height = param1.attribute("height");
         this._movable = Boolean(parseInt(param1.attribute("movable")));
      }
      
      override public function loadFromParamObject(param1:Object) : void
      {
         super.loadFromParamObject(param1);
         this.isoRotation = param1.R;
         this.calcBounds();
      }
      
      public function getBoundsRect() : Rectangle
      {
         this.calcBounds();
         return new Rectangle(_x,_y,this.getRotatedWidth(),this.getRotatedHeight());
      }
      
      public function getRotatedWidth() : int
      {
         if(this._isoRotation % 2 == 0)
         {
            return this._width;
         }
         return this._height;
      }
      
      public function getRotatedHeight() : int
      {
         if(this._isoRotation % 2 == 0)
         {
            return this._height;
         }
         return this._width;
      }
      
      public function get isoPos() : Point
      {
         if(_x >= 0 && _y >= 0)
         {
            return new Point(_x,_y);
         }
         return null;
      }
      
      public function set isoPos(param1:Point) : void
      {
         if(param1)
         {
            _x = param1.x;
            _y = param1.y;
         }
         this.calcBounds();
      }
      
      public function get isoRotation() : int
      {
         return this._isoRotation;
      }
      
      public function set isoRotation(param1:int) : void
      {
         this._isoRotation = param1;
         this.calcBounds();
      }
      
      public function calcBounds() : void
      {
         if(this._isoRotation % 2 == 0)
         {
            this._x2 = _x + this._width - 1;
            this._y2 = _y + this._height - 1;
         }
         else
         {
            this._x2 = _x + this._height - 1;
            this._y2 = _y + this._width - 1;
         }
      }
      
      public function getBlockedPoints() : Array
      {
         var _loc3_:int = 0;
         var _loc1_:Array = [];
         var _loc2_:int = 0;
         while(_loc2_ < this.getRotatedHeight())
         {
            _loc1_[_loc2_] = [];
            _loc3_ = 0;
            while(_loc3_ < this.getRotatedWidth())
            {
               _loc1_[_loc2_][_loc3_] = false;
               _loc3_++;
            }
            _loc2_++;
         }
         return _loc1_;
      }
      
      public function getWalkPoints() : Array
      {
         return this.getBlockedPoints();
      }
      
      public function isItemAvalibleByEvent() : Boolean
      {
         return true;
      }
      
      public function get isInGroup() : Boolean
      {
         return this._isInGroup;
      }
      
      public function set isInGroup(param1:Boolean) : void
      {
         this._isInGroup = param1;
      }
      
      public function get width() : int
      {
         return this._width;
      }
      
      public function set width(param1:int) : void
      {
         this._width = param1;
      }
      
      public function get height() : int
      {
         return this._height;
      }
      
      public function set height(param1:int) : void
      {
         this._height = param1;
      }
      
      public function get walkable() : Boolean
      {
         return this._walkable;
      }
      
      public function set walkable(param1:Boolean) : void
      {
         this._walkable = param1;
      }
      
      override public function set x(param1:int) : void
      {
         _x = param1;
         this.calcBounds();
      }
      
      override public function set y(param1:int) : void
      {
         _y = param1;
         this.calcBounds();
      }
      
      public function get x2() : int
      {
         return this._x2;
      }
      
      public function set x2(param1:int) : void
      {
      }
      
      public function get y2() : int
      {
         return this._y2;
      }
      
      public function set y2(param1:int) : void
      {
      }
      
      public function get movable() : Boolean
      {
         return this._movable;
      }
      
      public function set movable(param1:Boolean) : void
      {
         this._movable = param1;
      }
   }
}

