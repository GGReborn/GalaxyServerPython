package com.goodgamestudios.ui.combobox
{
   import com.goodgamestudios.signal.NoneValueSignal;
   import com.goodgamestudios.signal.StringSignal;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   import flash.utils.getQualifiedClassName;
   
   public class AComboBoxItem
   {
      
      private var _disp:DisplayObject;
      
      private var _selected:Boolean;
      
      private var _listItemClickSignal:StringSignal;
      
      private var _selectedItemClickSignal:NoneValueSignal;
      
      private var _className:String;
      
      protected var clickFunction:Function;
      
      protected var clickFunctionParams:Array;
      
      public function AComboBoxItem()
      {
         super();
         this._selectedItemClickSignal = new NoneValueSignal();
         this._listItemClickSignal = new StringSignal();
         this._className = getQualifiedClassName(this);
      }
      
      public function createAsset(param1:DisplayObject) : DisplayObject
      {
         this._disp = param1;
         this._disp.addEventListener(MouseEvent.CLICK,this.onItemMouseClick);
         this._disp.addEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
         this._disp.addEventListener(MouseEvent.MOUSE_OUT,this.onMouseOut);
         return this._disp;
      }
      
      public function setClickFunction(param1:Function, param2:Array = null) : void
      {
         this.clickFunction = param1;
         this.clickFunctionParams = param2;
      }
      
      protected function onItemMouseClick(param1:MouseEvent) : void
      {
         if(!this.selected)
         {
            this._listItemClickSignal.signal(this._className);
            if(this.clickFunction != null)
            {
               if(this.clickFunctionParams)
               {
                  this.clickFunction.apply(this,this.clickFunctionParams);
               }
               else
               {
                  this.clickFunction.call();
               }
            }
         }
         else
         {
            this._selectedItemClickSignal.signal();
         }
      }
      
      protected function onMouseOver(param1:MouseEvent) : void
      {
      }
      
      protected function onMouseOut(param1:MouseEvent) : void
      {
      }
      
      public function destroy() : void
      {
         this._disp.removeEventListener(MouseEvent.CLICK,this.onItemMouseClick);
         this._disp.removeEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
         this._disp.removeEventListener(MouseEvent.MOUSE_OUT,this.onMouseOut);
         this._selectedItemClickSignal.removeAll();
         this._listItemClickSignal.removeAll();
      }
      
      public function set x(param1:Number) : void
      {
         this._disp.x = param1;
      }
      
      public function get x() : Number
      {
         return this._disp.x;
      }
      
      public function get y() : Number
      {
         return this._disp.y;
      }
      
      public function set y(param1:Number) : void
      {
         this._disp.y = param1;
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
      
      public function get selected() : Boolean
      {
         return this._selected;
      }
      
      public function select() : void
      {
         this._selected = true;
      }
      
      public function get listItemClickSignal() : StringSignal
      {
         return this._listItemClickSignal;
      }
      
      public function get disp() : DisplayObject
      {
         return this._disp;
      }
      
      public function get selectedItemClickSignal() : NoneValueSignal
      {
         return this._selectedItemClickSignal;
      }
      
      public function get className() : String
      {
         return this._className;
      }
   }
}

