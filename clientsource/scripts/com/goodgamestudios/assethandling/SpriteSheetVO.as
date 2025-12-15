package com.goodgamestudios.assethandling
{
   import com.adobe.serialization.json.JSON;
   import com.goodgamestudios.rendering.analyse.LayerInfo;
   
   public class SpriteSheetVO
   {
      
      public var pngURL:String;
      
      public var jsonURL:String;
      
      private var _sheetName:String;
      
      private var _frames:Vector.<FrameVO>;
      
      private var _layerInfos:Vector.<LayerInfo>;
      
      private var offsetX:int;
      
      private var offsetY:int;
      
      private var _isFilled:Boolean = false;
      
      private var _width:Number = 0;
      
      private var _height:Number = 0;
      
      private var _x:Number = 0;
      
      private var _y:Number = 0;
      
      public function SpriteSheetVO(param1:String, param2:String, param3:String, param4:int = 0, param5:int = 0)
      {
         super();
         this._sheetName = param1;
         this.pngURL = param3;
         this.jsonURL = param2;
         this.offsetX = param4;
         this.offsetY = param5;
      }
      
      public function get frames() : Vector.<FrameVO>
      {
         return this._frames;
      }
      
      public function get sheetName() : String
      {
         return this._sheetName;
      }
      
      public function get layerInfos() : Vector.<LayerInfo>
      {
         return this._layerInfos;
      }
      
      public function initJSON(param1:String) : void
      {
         var _loc3_:Object = null;
         var _loc4_:Object = null;
         var _loc5_:Object = null;
         var _loc6_:FrameVO = null;
         var _loc7_:LayerInfo = null;
         this._frames = new Vector.<FrameVO>();
         var _loc2_:Object = com.adobe.serialization.json.JSON.decode(param1);
         if(_loc2_.frames[0])
         {
            _loc5_ = _loc2_.frames[0] as Object;
            if(_loc5_)
            {
               this._width = _loc5_.spriteSourceSize.w;
               this._height = _loc5_.spriteSourceSize.h;
               this._x = _loc5_.spriteSourceSize.x;
               this._y = _loc5_.spriteSourceSize.y;
            }
         }
         for each(_loc3_ in _loc2_.frames)
         {
            _loc6_ = new FrameVO(this.offsetX,this.offsetY);
            _loc6_.loadFromParamObject(_loc3_);
            this._frames.push(_loc6_);
         }
         this._layerInfos = new Vector.<LayerInfo>();
         for each(_loc4_ in _loc2_.fx)
         {
            _loc7_ = new LayerInfo(_loc4_.x,_loc4_.y,_loc4_.scale,_loc4_.index,_loc4_.name,_loc4_.rotation);
            this._layerInfos.push(_loc7_);
         }
         this._isFilled = true;
      }
      
      public function get isFilled() : Boolean
      {
         return this._isFilled;
      }
      
      public function get width() : Number
      {
         return this._width;
      }
      
      public function get height() : Number
      {
         return this._height;
      }
      
      public function get x() : Number
      {
         return this._x - this.offsetX;
      }
      
      public function get y() : Number
      {
         return this._y - this.offsetY;
      }
   }
}

