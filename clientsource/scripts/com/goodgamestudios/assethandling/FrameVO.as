package com.goodgamestudios.assethandling
{
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class FrameVO
   {
      
      private var _frameName:String;
      
      private var _posOnSheet:Rectangle;
      
      private var _registrationPoint:Point;
      
      private var offsetX:int;
      
      private var offsetY:int;
      
      public function FrameVO(param1:int = 0, param2:int = 0)
      {
         super();
         this.offsetX = param1;
         this.offsetY = param2;
      }
      
      public function loadFromParamObject(param1:Object) : void
      {
         var _loc2_:String = String(param1.filename);
         this._frameName = _loc2_.substr(0,_loc2_.length - 4);
         this._posOnSheet = new Rectangle(param1.frame.x,param1.frame.y,param1.frame.w,param1.frame.h);
         this._registrationPoint = new Point(this.offsetX - param1.spriteSourceSize.x,this.offsetY - param1.spriteSourceSize.y);
      }
      
      public function get frameName() : String
      {
         return this._frameName;
      }
      
      public function get posOnSheet() : Rectangle
      {
         return this._posOnSheet;
      }
      
      public function get registrationPoint() : Point
      {
         return this._registrationPoint;
      }
   }
}

