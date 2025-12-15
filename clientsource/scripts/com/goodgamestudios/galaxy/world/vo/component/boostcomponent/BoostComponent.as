package com.goodgamestudios.galaxy.world.vo.component.boostcomponent
{
   import com.goodgamestudios.component.AComponent;
   
   public class BoostComponent extends AComponent
   {
      
      public static const TYPE:String = "BOOST";
      
      private var _boostValue:Number;
      
      private var _boostType:String;
      
      private var _boostRange:int;
      
      public function BoostComponent()
      {
         super();
         type = TYPE;
      }
      
      public function get boostValue() : Number
      {
         return this._boostValue;
      }
      
      public function set boostValue(param1:Number) : void
      {
         this._boostValue = param1;
      }
      
      public function get boostType() : String
      {
         return this._boostType;
      }
      
      public function set boostType(param1:String) : void
      {
         this._boostType = param1;
      }
      
      public function get boostRange() : int
      {
         return this._boostRange;
      }
      
      public function set boostRange(param1:int) : void
      {
         this._boostRange = param1;
      }
   }
}

