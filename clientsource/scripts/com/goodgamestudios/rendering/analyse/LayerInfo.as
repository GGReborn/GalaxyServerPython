package com.goodgamestudios.rendering.analyse
{
   import flash.geom.Point;
   
   public class LayerInfo
   {
      
      private var _position:Point;
      
      private var _scale:Number;
      
      private var _index:int;
      
      private var _layerName:String;
      
      private var _rotation:Number;
      
      public function LayerInfo(param1:int, param2:int, param3:Number, param4:int, param5:String, param6:Number = 0)
      {
         super();
         this._position = new Point(param1,param2);
         this._scale = param3;
         this._index = param4;
         this._layerName = param5;
         this._rotation = param6;
      }
      
      public function get layerName() : String
      {
         return this._layerName;
      }
      
      public function get index() : int
      {
         return this._index;
      }
      
      public function get position() : Point
      {
         return this._position;
      }
      
      public function get scale() : Number
      {
         return this._scale;
      }
      
      public function get rotation() : Number
      {
         return this._rotation;
      }
   }
}

