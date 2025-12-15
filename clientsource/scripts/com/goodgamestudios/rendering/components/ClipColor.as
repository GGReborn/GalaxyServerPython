package com.goodgamestudios.rendering.components
{
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.geom.ColorTransform;
   
   public class ClipColor
   {
      
      private static var ct:ColorTransform = new ColorTransform();
      
      private var _colors:Vector.<uint>;
      
      private var _colorID:String;
      
      private var _colorChangeLayerName:String;
      
      private var _singleColorPrefix:String;
      
      public function ClipColor(param1:String, param2:Vector.<uint>, param3:String = "c")
      {
         super();
         this._colorChangeLayerName = param1;
         this._colors = param2;
         this._singleColorPrefix = param3;
         this.initColorID();
      }
      
      public function get colors() : Vector.<uint>
      {
         return this._colors;
      }
      
      public function get colorID() : String
      {
         return this._colorID;
      }
      
      private function initColorID() : void
      {
         var _loc1_:uint = 0;
         this._colorID = null;
         if(Boolean(this._colors) && this._colors.length > 0)
         {
            this._colorID = "";
            _loc1_ = 0;
            while(_loc1_ < this._colors.length)
            {
               this._colorID += String(this._colors[_loc1_]);
               _loc1_++;
            }
         }
      }
      
      public function colorClip(param1:DisplayObject) : void
      {
         var _loc2_:Sprite = null;
         this.colorLayer(param1 as Sprite);
         var _loc3_:int = 0;
         do
         {
            _loc2_ = param1[this._colorChangeLayerName + _loc3_];
            _loc3_++;
            this.colorLayer(_loc2_);
         }
         while(_loc2_);
         
      }
      
      private function colorLayer(param1:Sprite) : void
      {
         var _loc3_:Sprite = null;
         if(!param1)
         {
            return;
         }
         var _loc2_:uint = 0;
         while(_loc2_ < this.colors.length)
         {
            _loc3_ = param1[this._singleColorPrefix + String(_loc2_ + 1)];
            ct.color = this.colors[_loc2_];
            if(!_loc3_)
            {
               break;
            }
            _loc3_.transform.colorTransform = ct;
            _loc2_++;
         }
      }
   }
}

