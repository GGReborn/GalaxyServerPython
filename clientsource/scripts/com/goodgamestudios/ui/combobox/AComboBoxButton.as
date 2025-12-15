package com.goodgamestudios.ui.combobox
{
   import com.goodgamestudios.signal.NoneValueSignal;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   
   public class AComboBoxButton
   {
      
      private var _buttonClickSignal:NoneValueSignal;
      
      private var _disp:DisplayObject;
      
      public function AComboBoxButton(param1:DisplayObject)
      {
         super();
         this._buttonClickSignal = new NoneValueSignal();
         this._disp = param1;
         this._disp.addEventListener(MouseEvent.CLICK,this._onMouseClick);
         this._disp.addEventListener(MouseEvent.MOUSE_OVER,this._onMouseOver);
         this._disp.addEventListener(MouseEvent.MOUSE_OUT,this._onMouseOut);
      }
      
      private function _onMouseClick(param1:MouseEvent) : void
      {
         this._buttonClickSignal.signal();
      }
      
      protected function _onMouseOver(param1:MouseEvent) : void
      {
      }
      
      protected function _onMouseOut(param1:MouseEvent) : void
      {
      }
      
      public function destroy() : void
      {
         this._disp.removeEventListener(MouseEvent.CLICK,this._onMouseClick);
         this._disp.removeEventListener(MouseEvent.MOUSE_OVER,this._onMouseOver);
         this._disp.removeEventListener(MouseEvent.MOUSE_OUT,this._onMouseOut);
         this._buttonClickSignal.removeAll();
      }
      
      public function get buttonClickSignal() : NoneValueSignal
      {
         return this._buttonClickSignal;
      }
      
      public function set x(param1:int) : void
      {
         this.disp.x = param1;
      }
      
      public function get x() : int
      {
         return this.disp.x;
      }
      
      public function set width(param1:int) : void
      {
         this.disp.x = param1;
      }
      
      public function get width() : int
      {
         return this.disp.width;
      }
      
      public function get disp() : DisplayObject
      {
         return this._disp;
      }
   }
}

