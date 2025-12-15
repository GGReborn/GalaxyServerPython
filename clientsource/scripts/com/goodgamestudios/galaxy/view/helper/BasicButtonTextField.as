package com.goodgamestudios.galaxy.view.helper
{
   import com.goodgamestudios.language.fontManager.ILanguageFontManager;
   import com.goodgamestudios.textfield.FontConfigVO;
   import com.goodgamestudios.textfield.textfield.GGSTextFieldModel;
   import com.goodgamestudios.textfield.textfield.GoodgameTextField;
   import com.goodgamestudios.textfield.textfield.IInternalGGSTextField;
   import com.goodgamestudios.textfield.textfield.ITextComposer;
   import com.goodgamestudios.textfield.textfield.ITextFieldStrategy;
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
   import com.goodgamestudios.textfield.textfield.vo.TextVO;
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   public class BasicButtonTextField implements IInternalGGSTextField
   {
      
      private var advanced:IInternalGGSTextField;
      
      private var button:MovieClip;
      
      private var _groupNumber:Boolean;
      
      public function BasicButtonTextField(param1:MovieClip)
      {
         super();
         this.button = param1;
         this.advanced = new GoodgameTextField(this.button.textField);
      }
      
      public function get textField() : TextField
      {
         return this.advanced.originalTextField;
      }
      
      public function unregister() : void
      {
         this.advanced.unregister();
         this.button = null;
         this.advanced = null;
      }
      
      public function get groupNumber() : Boolean
      {
         return this._groupNumber;
      }
      
      public function set groupNumber(param1:Boolean) : void
      {
         this._groupNumber = param1;
      }
      
      public function displayText() : void
      {
         this.button.label = this.advanced.text;
      }
      
      public function displayLocalizedText(param1:String, param2:AbstractTextContentVO = null) : void
      {
         this.advanced.displayLocalizedText(param1,param2);
         this.displayText();
      }
      
      public function get textContent() : String
      {
         return this.advanced.text;
      }
      
      public function applyFontConfiguration(param1:FontConfigVO) : void
      {
         this.advanced.applyFontConfiguration(param1);
      }
      
      public function get originalFontConfig() : FontConfigVO
      {
         return this.advanced.originalFontConfig;
      }
      
      public function get loadedFontConfig() : FontConfigVO
      {
         return this.advanced as FontConfigVO;
      }
      
      public function set loadedFontConfig(param1:FontConfigVO) : void
      {
         this.advanced.loadedFontConfig = param1;
      }
      
      public function get uid() : Number
      {
         return this.advanced.uid;
      }
      
      public function useDefaultStrategy() : void
      {
         this.advanced.useDefaultStrategy();
      }
      
      public function useTLFStrategy() : void
      {
         this.advanced.useTLFStrategy();
      }
      
      public function set color(param1:Object) : void
      {
         this.advanced.color = param1;
      }
      
      public function get color() : Object
      {
         return this.advanced.color;
      }
      
      public function get x() : Number
      {
         return this.advanced.x;
      }
      
      public function get y() : Number
      {
         return this.advanced.y;
      }
      
      public function get width() : Number
      {
         return this.advanced.width;
      }
      
      public function get height() : Number
      {
         return this.advanced.height;
      }
      
      public function get click() : ClickSignal
      {
         return this.advanced.click;
      }
      
      public function set x(param1:Number) : void
      {
         this.advanced.x = param1;
      }
      
      public function set y(param1:Number) : void
      {
         this.advanced.y = param1;
      }
      
      public function set width(param1:Number) : void
      {
         this.advanced.width = param1;
      }
      
      public function set height(param1:Number) : void
      {
         this.advanced.height = param1;
      }
      
      public function set text(param1:String) : void
      {
         var _loc2_:TextVO = new TextVO(param1);
         this.advanced.textContentVO = _loc2_;
      }
      
      public function get text() : String
      {
         return this.advanced.text;
      }
      
      public function set textComposer(param1:ITextComposer) : void
      {
         this.advanced.textComposer = param1;
      }
      
      public function get textComposer() : ITextComposer
      {
         return this.advanced.textComposer;
      }
      
      public function get currentFontConfig() : FontConfigVO
      {
         return this.advanced.currentFontConfig;
      }
      
      public function set data(param1:Object) : void
      {
         this.advanced.data = param1;
      }
      
      public function get data() : Object
      {
         return this.advanced.data;
      }
      
      public function get focusIn() : FocusInSignal
      {
         return this.advanced.focusIn;
      }
      
      public function get focusOut() : FocusOutSignal
      {
         return this.advanced.focusOut;
      }
      
      public function setFocus() : void
      {
         this.advanced.setFocus();
      }
      
      public function set tabIndex(param1:uint) : void
      {
         this.advanced.tabIndex = param1;
      }
      
      public function get tabIndex() : uint
      {
         return this.advanced.tabIndex;
      }
      
      public function set tabEnabled(param1:Boolean) : void
      {
         this.advanced.tabEnabled = param1;
      }
      
      public function get tabEnabled() : Boolean
      {
         return this.advanced.tabEnabled;
      }
      
      public function set maxChars(param1:uint) : void
      {
         this.advanced.maxChars = param1;
      }
      
      public function get textContentVO() : AbstractTextContentVO
      {
         return this.advanced.textContentVO;
      }
      
      public function set textContentVO(param1:AbstractTextContentVO) : void
      {
         this.advanced.textContentVO = param1;
      }
      
      public function get multiline() : Boolean
      {
         return this.advanced.multiline;
      }
      
      public function set multiline(param1:Boolean) : void
      {
         this.advanced.multiline = param1;
      }
      
      public function get textWidth() : Number
      {
         return this.advanced.textWidth;
      }
      
      public function get textHeight() : Number
      {
         return this.advanced.textHeight;
      }
      
      public function get keyDown() : KeyDownSignal
      {
         return this.advanced.keyDown;
      }
      
      public function get keyUp() : KeyUpSignal
      {
         return this.advanced.keyUp;
      }
      
      public function get mouseOver() : MouseOverSignal
      {
         return this.advanced.mouseOver;
      }
      
      public function get mouseOut() : MouseOutSignal
      {
         return this.advanced.mouseOut;
      }
      
      public function get caretIndex() : uint
      {
         return this.advanced.caretIndex;
      }
      
      public function set mouseEnabled(param1:Boolean) : void
      {
         this.advanced.mouseEnabled = param1;
      }
      
      public function get mouseEnabled() : Boolean
      {
         return this.advanced.mouseEnabled;
      }
      
      public function set verticalAlign(param1:String) : void
      {
         this.advanced.verticalAlign = param1;
      }
      
      public function setSelection(param1:int, param2:int) : void
      {
         this.advanced.setSelection(param1,param2);
      }
      
      public function get selectable() : Boolean
      {
         return this.advanced.selectable;
      }
      
      public function set selectable(param1:Boolean) : void
      {
         this.advanced.selectable = true;
      }
      
      public function set type(param1:String) : void
      {
         this.advanced.type = param1;
      }
      
      public function get type() : String
      {
         return this.advanced.type;
      }
      
      public function get size() : Object
      {
         return this.advanced.size;
      }
      
      public function set size(param1:Object) : void
      {
         this.advanced.size = param1;
      }
      
      public function set indent(param1:Number) : void
      {
         this.advanced.model.indent = param1;
      }
      
      public function get model() : GGSTextFieldModel
      {
         return this.advanced.model;
      }
      
      public function get wordwrap() : Boolean
      {
         return this.advanced.wordwrap;
      }
      
      public function set wordwrap(param1:Boolean) : void
      {
         this.advanced.wordwrap = param1;
      }
      
      public function get htmlLinkClick() : HTMLLinkClickSignal
      {
         return this.advanced.htmlLinkClick;
      }
      
      public function set textAlign(param1:String) : void
      {
         this.advanced.textAlign = param1;
      }
      
      public function get visible() : Boolean
      {
         return this.advanced.visible;
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.advanced.visible = param1;
      }
      
      public function get originalTextField() : TextField
      {
         return this.advanced.originalTextField;
      }
      
      public function clearText() : void
      {
         this.advanced.clearText();
      }
      
      public function restoreTextContent() : void
      {
         this.advanced.restoreTextContent();
      }
      
      public function get restrict() : String
      {
         return this.advanced.restrict;
      }
      
      public function set restrict(param1:String) : void
      {
         this.advanced.restrict = param1;
      }
      
      public function get textInput() : TextInputSignal
      {
         return this.advanced.textInput;
      }
      
      public function updateProperties(param1:Boolean = false) : void
      {
         this.advanced.updateProperties(param1);
      }
      
      public function get textStrategy() : ITextFieldStrategy
      {
         return this.advanced.textStrategy;
      }
      
      public function set autoSize(param1:String) : void
      {
         this.advanced.textStrategy.autoSize = param1;
      }
      
      public function set fontManager(param1:ILanguageFontManager) : void
      {
         this.advanced.fontManager = param1;
      }
      
      public function get scaleX() : Number
      {
         return this.advanced.scaleX;
      }
      
      public function set scaleX(param1:Number) : void
      {
         this.advanced.scaleX = param1;
      }
      
      public function get scaleY() : Number
      {
         return this.advanced.scaleY;
      }
      
      public function set scaleY(param1:Number) : void
      {
         this.advanced.scaleY = param1;
      }
      
      public function get rotation() : Number
      {
         return this.advanced.rotation;
      }
      
      public function set rotation(param1:Number) : void
      {
         this.advanced.rotation = param1;
      }
      
      public function get background() : Boolean
      {
         return this.advanced.background;
      }
      
      public function set background(param1:Boolean) : void
      {
         this.advanced.background = param1;
      }
      
      public function get backgroundColor() : uint
      {
         return this.advanced.backgroundColor;
      }
      
      public function set backgroundColor(param1:uint) : void
      {
         this.advanced.backgroundColor = param1;
      }
   }
}

