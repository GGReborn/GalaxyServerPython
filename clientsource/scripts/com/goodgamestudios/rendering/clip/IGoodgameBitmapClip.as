package com.goodgamestudios.rendering.clip
{
   import flash.display.Bitmap;
   
   public interface IGoodgameBitmapClip extends IGoodgameClip
   {
      
      function get bmpImage() : Bitmap;
      
      function hitTestPoint(param1:Number, param2:Number, param3:Boolean = false) : Boolean;
      
      function isHit(param1:int, param2:int) : Boolean;
   }
}

