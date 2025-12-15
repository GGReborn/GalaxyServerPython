package com.goodgamestudios.ui.combobox
{
   public interface IComboBoxExpandedBackground extends IComboBoxElement
   {
      
      function set x(param1:Number) : void;
      
      function get x() : Number;
      
      function set y(param1:Number) : void;
      
      function get y() : Number;
      
      function get initWidth() : Number;
      
      function get initHeight() : Number;
      
      function set width(param1:Number) : void;
      
      function get width() : Number;
      
      function set height(param1:Number) : void;
      
      function get height() : Number;
      
      function setSize(param1:int, param2:Number) : void;
      
      function set isScalable(param1:Boolean) : void;
      
      function get isScalable() : Boolean;
   }
}

