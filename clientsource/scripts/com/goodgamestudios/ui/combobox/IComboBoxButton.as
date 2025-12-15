package com.goodgamestudios.ui.combobox
{
   import com.goodgamestudios.signal.NoneValueSignal;
   
   public interface IComboBoxButton extends IComboBoxElement
   {
      
      function get buttonClickSignal() : NoneValueSignal;
      
      function set x(param1:int) : void;
      
      function get x() : int;
      
      function set width(param1:int) : void;
      
      function get width() : int;
   }
}

