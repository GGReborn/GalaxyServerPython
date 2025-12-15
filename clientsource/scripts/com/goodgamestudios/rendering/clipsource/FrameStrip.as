package com.goodgamestudios.rendering.clipsource
{
   public class FrameStrip
   {
      
      private var _frames:Vector.<FlattenedImage> = new Vector.<FlattenedImage>();
      
      public function FrameStrip()
      {
         super();
      }
      
      public function addFrame(param1:FlattenedImage) : void
      {
         this._frames.push(param1);
      }
      
      public function getFrame(param1:int) : FlattenedImage
      {
         if(param1 >= 0 && param1 < this._frames.length)
         {
            return this._frames[param1];
         }
         return null;
      }
      
      public function setFrame(param1:int, param2:FlattenedImage) : void
      {
         if(param1 < this._frames.length)
         {
            this._frames[param1] = param2;
         }
      }
      
      public function get frameAmount() : int
      {
         return this._frames.length;
      }
      
      public function get hasMultipleFrames() : Boolean
      {
         return this._frames.length > 1;
      }
      
      public function removeLastFrames(param1:uint) : void
      {
         var _loc2_:int = 0;
         if(this._frames.length >= param1)
         {
            _loc2_ = 0;
            while(_loc2_ < param1)
            {
               this._frames.pop();
               _loc2_++;
            }
         }
      }
      
      public function destroy() : void
      {
         var _loc1_:FlattenedImage = null;
         for each(_loc1_ in this._frames)
         {
            _loc1_.dispose();
         }
         this._frames = null;
      }
   }
}

