package com.goodgamestudios.galaxy.view.tooltips.elements
{
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import flash.display.DisplayObjectContainer;
   import flash.text.TextField;
   
   public class DynamicToolTipElementRightTextRed extends DynamicToolTipElementRightText implements IDynamicToolTipElement
   {
      
      public function DynamicToolTipElementRightTextRed(param1:String, param2:Array = null)
      {
         super(param1,param2);
      }
      
      override public function initElement(param1:DisplayObjectContainer) : void
      {
         super.initElement(param1);
         TextField(elementMC.txt_value).textColor = Constants_Basic.NEG_VALUE_COLOR;
      }
   }
}

