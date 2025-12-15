package com.goodgamestudios.galaxy.world.vo.component.boostcomponent
{
   public class BoostComponentDecorator extends BoostComponent
   {
      
      protected var component:BoostComponent;
      
      public function BoostComponentDecorator(param1:BoostComponent)
      {
         this.component = param1;
         super();
      }
      
      override public function get boostRange() : int
      {
         return this.component.boostRange;
      }
      
      override public function set boostRange(param1:int) : void
      {
         this.component.boostRange = param1;
      }
      
      override public function get boostType() : String
      {
         return this.component.boostType;
      }
      
      override public function set boostType(param1:String) : void
      {
         this.component.boostType = param1;
      }
      
      override public function get boostValue() : Number
      {
         return this.component.boostValue;
      }
      
      override public function set boostValue(param1:Number) : void
      {
         this.component.boostValue = param1;
      }
   }
}

