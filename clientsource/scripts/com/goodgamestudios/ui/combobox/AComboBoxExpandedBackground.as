package com.goodgamestudios.ui.combobox
{
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   
   public class AComboBoxExpandedBackground
   {
      
      private var _disp:DisplayObject;
      
      private var _initWidth:int;
      
      private var _initHeight:int;
      
      private var _isScalable:Boolean;
      
      public function AComboBoxExpandedBackground(param1:DisplayObject)
      {
         super();
         this._disp = param1;
         this._disp.addEventListener(MouseEvent.CLICK,this._onMouseClick);
         this._disp.addEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
         this._disp.addEventListener(MouseEvent.MOUSE_OUT,this.onMouseOut);
         this._initWidth = param1.width;
         this._initHeight = param1.height;
      }
      
      public function setSize(param1:int, param2:Number) : void
      {
         if(Boolean(this._disp.scale9Grid) && this._isScalable)
         {
            this._disp.width = this.initWidth + param1 - this._disp.scale9Grid.width;
            this._disp.height = this._initHeight + param2 - this._disp.scale9Grid.height;
         }
         else if(this._isScalable)
         {
            this._disp.width = param1;
            this._disp.height = param2;
         }
      }
      
      public function set scaleX(param1:Number) : void
      {
         this._disp.scaleX = param1;
      }
      
      public function get scaleX() : Number
      {
         return this._disp.scaleX;
      }
      
      public function set scaleY(param1:Number) : void
      {
         this._disp.scaleY = param1;
      }
      
      public function get scaleY() : Number
      {
         return this._disp.scaleY;
      }
      
      public function set x(param1:Number) : void
      {
         this._disp.x = param1;
      }
      
      public function get x() : Number
      {
         return this._disp.x;
      }
      
      public function set y(param1:Number) : void
      {
         this._disp.y = param1;
      }
      
      public function get y() : Number
      {
         return this._disp.y;
      }
      
      public function set width(param1:Number) : void
      {
         this._disp.width = param1;
      }
      
      public function get width() : Number
      {
         return this._disp.width;
      }
      
      public function set height(param1:Number) : void
      {
         this._disp.height = param1;
      }
      
      public function get height() : Number
      {
         return this._disp.height;
      }
      
      private function _onMouseClick(param1:MouseEvent) : void
      {
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
      }
      
      public function destroy() : void
      {
      }
      
      public function get disp() : DisplayObject
      {
         return this._disp;
      }
      
      public function get initWidth() : Number
      {
         return this._initWidth;
      }
      
      public function get initHeight() : Number
      {
         return this._initHeight;
      }
      
      public function get isScalable() : Boolean
      {
         return this._isScalable;
      }
      
      public function set isScalable(param1:Boolean) : void
      {
         this._isScalable = param1;
      }
   }
}

