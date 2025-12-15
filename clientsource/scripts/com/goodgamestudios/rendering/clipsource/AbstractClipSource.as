package com.goodgamestudios.rendering.clipsource
{
   import com.goodgamestudios.rendering.components.ClipColor;
   import flash.geom.Rectangle;
   
   public class AbstractClipSource
   {
      
      protected var _cacheId:String;
      
      protected var _framesStrip:FrameStrip = new FrameStrip();
      
      protected var debugColor:uint;
      
      protected var _colorData:Vector.<ClipColor>;
      
      protected var _clipBounds:Rectangle = new Rectangle();
      
      public function AbstractClipSource()
      {
         super();
      }
      
      public function get cacheId() : String
      {
         return this._cacheId;
      }
      
      public function get frameStrip() : FrameStrip
      {
         return this._framesStrip;
      }
      
      public function get colorID() : String
      {
         var _loc1_:String = null;
         var _loc2_:int = 0;
         if(Boolean(this._colorData) && this._colorData.length > 0)
         {
            _loc1_ = "";
            _loc2_ = 0;
            while(_loc2_ < this._colorData.length)
            {
               _loc1_ += this._colorData[_loc2_].colorID;
               _loc2_++;
            }
            return _loc1_;
         }
         return null;
      }
      
      public function get clipBounds() : Rectangle
      {
         return this._clipBounds;
      }
      
      protected function addToClipBounds(param1:Rectangle) : void
      {
         if(!this._clipBounds)
         {
            this._clipBounds = new Rectangle();
         }
         this._clipBounds = this._clipBounds.union(param1);
      }
      
      public function destroy() : void
      {
         if(this._framesStrip)
         {
            this._framesStrip.destroy();
            this._framesStrip = null;
         }
      }
   }
}

