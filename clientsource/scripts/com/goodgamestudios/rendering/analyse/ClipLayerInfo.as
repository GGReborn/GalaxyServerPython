package com.goodgamestudios.rendering.analyse
{
   import flash.display.DisplayObjectContainer;
   
   public class ClipLayerInfo
   {
      
      private var _layer:Vector.<LayerInfo>;
      
      public function ClipLayerInfo(param1:DisplayObjectContainer = null)
      {
         super();
         if(param1)
         {
            this.parseLayer(param1);
         }
      }
      
      public function get layer() : Vector.<LayerInfo>
      {
         return this._layer;
      }
      
      public function set layer(param1:Vector.<LayerInfo>) : void
      {
         this._layer = param1;
      }
      
      private function parseLayer(param1:DisplayObjectContainer) : void
      {
         var _loc2_:DisplayObjectContainer = null;
         var _loc3_:DisplayObjectContainer = null;
         var _loc4_:LayerInfo = null;
         var _loc7_:String = null;
         var _loc8_:int = 0;
         this._layer = new Vector.<LayerInfo>();
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         while(_loc6_ < param1.numChildren)
         {
            _loc2_ = param1.getChildAt(_loc6_) as DisplayObjectContainer;
            if(_loc2_)
            {
               _loc7_ = _loc2_.name;
               if(_loc2_.numChildren > 0)
               {
                  _loc8_ = 0;
                  while(_loc8_ < _loc2_.numChildren)
                  {
                     _loc3_ = _loc2_.getChildAt(_loc8_) as DisplayObjectContainer;
                     if(_loc3_)
                     {
                        _loc4_ = new LayerInfo(_loc3_.x,_loc3_.y,_loc3_.scaleX,_loc5_,_loc7_,_loc3_.rotation);
                        this._layer.push(_loc4_);
                        _loc5_++;
                     }
                     _loc8_++;
                  }
               }
               else
               {
                  _loc4_ = new LayerInfo(_loc2_.x,_loc2_.y,_loc2_.scaleX,_loc5_,_loc7_,_loc2_.rotation);
                  this._layer.push(_loc4_);
                  _loc5_++;
               }
            }
            _loc6_++;
         }
      }
      
      public function getLayerByName(param1:String) : Vector.<LayerInfo>
      {
         var _loc3_:LayerInfo = null;
         var _loc2_:Vector.<LayerInfo> = new Vector.<LayerInfo>();
         for each(_loc3_ in this._layer)
         {
            if(_loc3_.layerName == param1)
            {
               _loc2_.push(_loc3_);
            }
         }
         return _loc2_;
      }
   }
}

