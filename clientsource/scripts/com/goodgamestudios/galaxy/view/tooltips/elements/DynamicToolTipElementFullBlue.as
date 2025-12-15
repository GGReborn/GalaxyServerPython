package com.goodgamestudios.galaxy.view.tooltips.elements
{
   import flash.display.MovieClip;
   
   public class DynamicToolTipElementFullBlue extends DynamicToolTipElementFull
   {
      
      public function DynamicToolTipElementFullBlue(param1:String, param2:Array = null, param3:* = null, param4:MovieClip = null)
      {
         super(param1,param2,param3,param4);
      }
      
      override public function createElement() : void
      {
         _elementMC = new DynamicElementToolTipElementFullComponentBlue();
         holder.addChild(elementMC);
      }
   }
}

