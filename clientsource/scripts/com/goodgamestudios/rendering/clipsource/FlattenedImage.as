package com.goodgamestudios.rendering.clipsource
{
   import flash.display.BitmapData;
   
   public final class FlattenedImage extends BitmapData
   {
      
      private var _registrationPointX:Number = 0;
      
      private var _registrationPointY:Number = 0;
      
      public function FlattenedImage(param1:int, param2:int, param3:Number, param4:Number, param5:uint)
      {
         this._registrationPointX = param3;
         this._registrationPointY = param4;
         var _loc6_:Boolean = false;
         if(param5 == 0)
         {
            param5 = 16777215;
            _loc6_ = true;
         }
         if(param1 <= 0)
         {
            param1 = 1;
         }
         if(param2 <= 0)
         {
            param2 = 1;
         }
         super(param1,param2,_loc6_,param5);
      }
      
      public function get registrationPointX() : Number
      {
         return this._registrationPointX;
      }
      
      public function get registrationPointY() : Number
      {
         return this._registrationPointY;
      }
      
      public function setRegistrationPointX(param1:Number) : void
      {
         this._registrationPointX = param1;
      }
      
      public function setRegistrationPointY(param1:Number) : void
      {
         this._registrationPointY = param1;
      }
   }
}

