package
{
   import flash.display.MovieClip;
   import flash.geom.Rectangle;
   
   public dynamic class BasicProgressBar extends MovieClip
   {
      
      public function BasicProgressBar()
      {
         super();
         mask = null;
      }
      
      override public function set scaleX(param1:Number) : void
      {
         var _loc2_:MovieClip = null;
         var _loc3_:Rectangle = null;
         if(!mask)
         {
            _loc2_ = new MovieClip();
            _loc3_ = getBounds(null);
            _loc2_.graphics.beginFill(16746751);
            _loc2_.graphics.drawRect(_loc3_.left,_loc3_.top,_loc3_.width,_loc3_.height);
            _loc2_.graphics.endFill();
            addChild(_loc2_);
            mask = _loc2_;
         }
         (mask as MovieClip).scaleX = param1;
      }
   }
}

