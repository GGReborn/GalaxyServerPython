package com.goodgamestudios.ui.combobox
{
   import com.goodgamestudios.signal.NoneValueSignal;
   import com.goodgamestudios.signal.StringSignal;
   
   public interface IComboBoxItem extends IComboBoxElement
   {
      
      function setClickFunction(param1:Function, param2:Array = null) : void;
      
      function select() : void;
      
      function get selectedItemClickSignal() : NoneValueSignal;
      
      function get listItemClickSignal() : StringSignal;
      
      function get selected() : Boolean;
      
      function get className() : String;
      
      function get width() : Number;
      
      function set width(param1:Number) : void;
      
      function get height() : Number;
      
      function set height(param1:Number) : void;
      
      function get x() : Number;
      
      function set x(param1:Number) : void;
      
      function get y() : Number;
      
      function set y(param1:Number) : void;
   }
}

