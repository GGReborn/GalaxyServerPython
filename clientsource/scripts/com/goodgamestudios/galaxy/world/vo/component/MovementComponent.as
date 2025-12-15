package com.goodgamestudios.galaxy.world.vo.component
{
   import com.goodgamestudios.component.AComponent;
   import flash.geom.Point;
   
   public class MovementComponent extends AComponent
   {
      
      public static const TYPE:String = "MOVEMENT";
      
      private var _targetPosition:Point;
      
      private var _action:int;
      
      private var _x:Number;
      
      private var _y:Number;
      
      private var _objectPostion:Point;
      
      public function MovementComponent()
      {
         super();
         type = TYPE;
         this._objectPostion = new Point();
      }
      
      public function get targetPosition() : Point
      {
         return this._targetPosition;
      }
      
      public function set targetPosition(param1:Point) : void
      {
         this._targetPosition = param1;
      }
      
      public function get action() : int
      {
         return this._action;
      }
      
      public function set action(param1:int) : void
      {
         this._action = param1;
      }
      
      public function get x() : Number
      {
         return this._x;
      }
      
      public function set x(param1:Number) : void
      {
         this._x = param1;
         this.objectPostion.x = this._x;
      }
      
      public function get y() : Number
      {
         return this._y;
      }
      
      public function set y(param1:Number) : void
      {
         this._y = param1;
         this.objectPostion.y = this._y;
      }
      
      public function get objectPostion() : Point
      {
         return this._objectPostion;
      }
   }
}

