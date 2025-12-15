package com.goodgamestudios.galaxy.world.vo.component
{
   import com.goodgamestudios.component.AComponent;
   
   public class AssetComponent extends AComponent
   {
      
      public static const TYPE:String = "ASSET";
      
      private var _originImageSizeW:Number;
      
      private var _originImageSizeH:Number;
      
      public function AssetComponent()
      {
         super();
         type = TYPE;
      }
      
      public function get originImageSizeW() : Number
      {
         return this._originImageSizeW;
      }
      
      public function set originImageSizeW(param1:Number) : void
      {
         this._originImageSizeW = param1;
      }
      
      public function get originImageSizeH() : Number
      {
         return this._originImageSizeH;
      }
      
      public function set originImageSizeH(param1:Number) : void
      {
         this._originImageSizeH = param1;
      }
   }
}

