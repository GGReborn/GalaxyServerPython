package
{
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Rectangle;
   
   public class GoodgameMovieClip extends MovieClip
   {
      
      public function GoodgameMovieClip()
      {
         super();
         this.clear();
      }
      
      public function clear() : void
      {
         this.scaleX = this.scaleY = 1;
         while(this.numChildren > 0)
         {
            this.removeChildAt(0);
         }
      }
      
      public function replaceIcon(param1:Class = null) : void
      {
         if(param1)
         {
            if(this.numChildren > 0)
            {
               if(!(this.getChildAt(0) is param1))
               {
                  this.clear();
                  this.addChild(new param1());
               }
            }
            else
            {
               this.addChild(new param1());
            }
         }
         else
         {
            this.clear();
         }
      }
      
      public function centerChildren(param1:int, param2:int) : void
      {
         var _loc3_:Rectangle = this.getBounds(null);
         var _loc4_:Number = param2 / _loc3_.width;
         if(_loc3_.height * _loc4_ > param1)
         {
            _loc4_ = param1 / _loc3_.height;
         }
         var _loc5_:DisplayObject = this.getChildAt(0) as DisplayObject;
         _loc5_.x = -(_loc3_.width * _loc4_ / 2 + _loc3_.left * _loc4_);
         _loc5_.y = -(_loc3_.height * _loc4_ / 2 + _loc3_.top * _loc4_);
         _loc5_.scaleX = _loc5_.scaleY = _loc4_;
      }
      
      public function scaleToFit(param1:Number, param2:Number) : void
      {
         var _loc3_:Number = Math.min(param1 / (this.width / this.scaleX),param2 / (this.height / this.scaleY));
         this.scaleX = this.scaleY = _loc3_;
      }
      
      public function scaleDownToFit(param1:Number, param2:Number) : void
      {
         var _loc3_:Number = Math.min(param1 / (this.width / this.scaleX),param2 / (this.height / this.scaleY));
         if(_loc3_ < this.scaleX)
         {
            this.scaleX = this.scaleY = _loc3_;
         }
      }
      
      public function stopAllMovies(param1:DisplayObjectContainer = null) : void
      {
         var _loc2_:MovieClip = this as MovieClip;
         if(_loc2_)
         {
            _loc2_.stop();
         }
         var _loc3_:int = 0;
         while(_loc3_ < param1.numChildren)
         {
            this.stopAllMovies(param1.getChildAt(_loc3_) as DisplayObjectContainer);
            _loc3_++;
         }
      }
      
      public function stopAllMoviesGotoFrameOne(param1:DisplayObjectContainer = null) : void
      {
         var _loc2_:MovieClip = this as MovieClip;
         if(_loc2_)
         {
            _loc2_.gotoAndStop(1);
         }
         var _loc3_:int = 0;
         while(_loc3_ < param1.numChildren)
         {
            this.stopAllMoviesGotoFrameOne(param1.getChildAt(_loc3_) as DisplayObjectContainer);
            _loc3_++;
         }
      }
      
      public function playAllMovies(param1:DisplayObjectContainer = null) : void
      {
         var _loc2_:MovieClip = this as MovieClip;
         if(Boolean(_loc2_) && _loc2_.totalFrames > 1)
         {
            _loc2_.play();
         }
         var _loc3_:int = 0;
         while(_loc3_ < param1.numChildren)
         {
            this.playAllMovies(param1.getChildAt(_loc3_) as DisplayObjectContainer);
            _loc3_++;
         }
      }
   }
}

