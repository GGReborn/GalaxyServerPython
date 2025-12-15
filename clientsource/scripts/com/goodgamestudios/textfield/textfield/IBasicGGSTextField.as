package com.goodgamestudios.textfield.textfield
{
   import com.goodgamestudios.textfield.textfield.signals.ClickSignal;
   import com.goodgamestudios.textfield.textfield.signals.FocusInSignal;
   import com.goodgamestudios.textfield.textfield.signals.FocusOutSignal;
   import com.goodgamestudios.textfield.textfield.signals.HTMLLinkClickSignal;
   import com.goodgamestudios.textfield.textfield.signals.KeyDownSignal;
   import com.goodgamestudios.textfield.textfield.signals.KeyUpSignal;
   import com.goodgamestudios.textfield.textfield.signals.MouseOutSignal;
   import com.goodgamestudios.textfield.textfield.signals.MouseOverSignal;
   import com.goodgamestudios.textfield.textfield.signals.TextInputSignal;
   import com.goodgamestudios.textfield.textfield.vo.AbstractTextContentVO;
   
   public interface IBasicGGSTextField
   {
      
      function get text() : String;
      
      function get textContentVO() : AbstractTextContentVO;
      
      function set textContentVO(param1:AbstractTextContentVO) : void;
      
      function clearText() : void;
      
      function restoreTextContent() : void;
      
      function get x() : Number;
      
      function set x(param1:Number) : void;
      
      function get y() : Number;
      
      function set y(param1:Number) : void;
      
      function get width() : Number;
      
      function set width(param1:Number) : void;
      
      function get height() : Number;
      
      function set height(param1:Number) : void;
      
      function get textWidth() : Number;
      
      function get textHeight() : Number;
      
      function get visible() : Boolean;
      
      function set visible(param1:Boolean) : void;
      
      function get scaleX() : Number;
      
      function set scaleX(param1:Number) : void;
      
      function get scaleY() : Number;
      
      function set scaleY(param1:Number) : void;
      
      function get rotation() : Number;
      
      function set rotation(param1:Number) : void;
      
      function get background() : Boolean;
      
      function set background(param1:Boolean) : void;
      
      function get backgroundColor() : uint;
      
      function set backgroundColor(param1:uint) : void;
      
      function get multiline() : Boolean;
      
      function set multiline(param1:Boolean) : void;
      
      function get restrict() : String;
      
      function set restrict(param1:String) : void;
      
      function get wordwrap() : Boolean;
      
      function set wordwrap(param1:Boolean) : void;
      
      function setFocus() : void;
      
      function set tabIndex(param1:uint) : void;
      
      function get tabIndex() : uint;
      
      function set tabEnabled(param1:Boolean) : void;
      
      function get tabEnabled() : Boolean;
      
      function set maxChars(param1:uint) : void;
      
      function setSelection(param1:int, param2:int) : void;
      
      function set selectable(param1:Boolean) : void;
      
      function get selectable() : Boolean;
      
      function set type(param1:String) : void;
      
      function get type() : String;
      
      function set mouseEnabled(param1:Boolean) : void;
      
      function get mouseEnabled() : Boolean;
      
      function get click() : ClickSignal;
      
      function get focusIn() : FocusInSignal;
      
      function get focusOut() : FocusOutSignal;
      
      function get keyUp() : KeyUpSignal;
      
      function get keyDown() : KeyDownSignal;
      
      function get mouseOver() : MouseOverSignal;
      
      function get mouseOut() : MouseOutSignal;
      
      function get htmlLinkClick() : HTMLLinkClickSignal;
      
      function get textInput() : TextInputSignal;
      
      function set color(param1:Object) : void;
      
      function get color() : Object;
      
      function get size() : Object;
      
      function set size(param1:Object) : void;
      
      function set autoSize(param1:String) : void;
      
      function set verticalAlign(param1:String) : void;
      
      function set textAlign(param1:String) : void;
      
      function set data(param1:Object) : void;
      
      function get data() : Object;
      
      function get caretIndex() : uint;
      
      function set indent(param1:Number) : void;
   }
}

