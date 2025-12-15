package com.goodgamestudios.galaxy.world.vo.component.boostcomponent
{
   public class DecorationBuildingBoostComponent extends BoostComponentDecorator
   {
      
      private const DECORATIONVALUEFACTOR:int = 10;
      
      public function DecorationBuildingBoostComponent(param1:BoostComponent)
      {
         super(param1);
      }
      
      override public function set boostValue(param1:Number) : void
      {
         super.boostValue = param1 / this.DECORATIONVALUEFACTOR;
      }
   }
}

