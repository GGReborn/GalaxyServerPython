package com.goodgamestudios.galaxy.view.components
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   
   public class GalaxyBitmapDrawer extends MovieClip
   {
      
      public function GalaxyBitmapDrawer(param1:Number, param2:Number, param3:uint, param4:Number = 1)
      {
         var _loc6_:Bitmap = null;
         super();
         var _loc5_:BitmapData = new BitmapData(param1,param2,false,param3);
         _loc6_ = new Bitmap(_loc5_);
         _loc6_.alpha = param4;
         this.mouseChildren = false;
         addChild(_loc6_);
      }
   }
}

