package com.goodgamestudios.textfield.textfield
{
   import com.goodgamestudios.language.countryMapper.GGSCountryController;
   import com.goodgamestudios.stringhelper.TextValide;
   import com.goodgamestudios.textfield.FontConfigVO;
   import com.goodgamestudios.textfield.textfield.constants.GGSTextAlign;
   import com.goodgamestudios.textfield.textfield.constants.GGSVerticalAlign;
   import com.goodgamestudios.textfield.textfield.html.HTMLLinkFormatsVO;
   import com.goodgamestudios.textfield.textfield.html.HTMLTextVO;
   import com.goodgamestudios.textfield.textfield.signals.HTMLLinkClickSignal;
   import com.goodgamestudios.textfield.textfield.vo.AbstractTextContentVO;
   import flash.events.Event;
   import flash.events.FocusEvent;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.events.TextEvent;
   import flash.text.StyleSheet;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFieldType;
   import flash.text.TextFormat;
   import flash.text.TextLineMetrics;
   
   public class GGSTextFieldDefaultStrategy implements ITextFieldStrategy
   {
      
      public static const NAME:String = "GGSTextFieldDefaultStrategy";
      
      private var _textField:IInternalGGSTextField;
      
      private var _currentFontConfig:FontConfigVO;
      
      private var _textFieldText:String;
      
      private var _originalPosY:Number;
      
      private var _originalHeight:Number;
      
      private var _originalTextHeight:Number;
      
      private var _textLineMetrics:TextLineMetrics;
      
      public function GGSTextFieldDefaultStrategy(param1:IInternalGGSTextField)
      {
         super();
         this._textField = param1;
         this._currentFontConfig = this._textField.originalFontConfig;
         this._textFieldText = this._textField.originalTextField.text;
         this._originalPosY = this._textField.originalTextField.y;
         this._originalHeight = this._textField.originalTextField.height;
         this._originalTextHeight = this._textField.originalTextField.textHeight;
         this._textLineMetrics = this._textField.originalTextField.getLineMetrics(0);
      }
      
      private function deactivateInputFieldBehaviour() : void
      {
         this._textField.originalTextField.removeEventListener(KeyboardEvent.KEY_DOWN,this.onKeyDownEvent);
         this._textField.originalTextField.removeEventListener(FocusEvent.FOCUS_OUT,this.onFocusOutEvent);
         this._textField.originalTextField.removeEventListener(FocusEvent.FOCUS_IN,this.onFocusInEvent);
         this._textField.originalTextField.removeEventListener(Event.CHANGE,this.onChangeEvent);
      }
      
      private function activateInputFieldBehaviour() : void
      {
         this._textField.originalTextField.addEventListener(KeyboardEvent.KEY_DOWN,this.onKeyDownEvent);
         this._textField.originalTextField.addEventListener(FocusEvent.FOCUS_OUT,this.onFocusOutEvent);
         this._textField.originalTextField.addEventListener(FocusEvent.FOCUS_IN,this.onFocusInEvent);
         this._textField.originalTextField.addEventListener(Event.CHANGE,this.onChangeEvent);
      }
      
      private function onKeyDownEvent(param1:KeyboardEvent) : void
      {
         param1.stopPropagation();
         this._textField.keyDown.dispatchTyped(param1);
      }
      
      private function onKeyUpEvent(param1:KeyboardEvent) : void
      {
         param1.stopPropagation();
         this._textField.keyUp.dispatchTyped(param1);
      }
      
      private function onMouseOutEvent(param1:MouseEvent) : void
      {
         this._textField.mouseOut.dispatchTyped(this._textField as IBasicGGSTextField);
      }
      
      private function onMouseOverEvent(param1:MouseEvent) : void
      {
         this._textField.mouseOver.dispatchTyped(this._textField as IBasicGGSTextField);
      }
      
      private function onChangeEvent(param1:Event) : void
      {
         this._textField.model.text = this._textField.originalTextField.text;
      }
      
      private function onFocusInEvent(param1:FocusEvent) : void
      {
         this._textField.focusIn.dispatchTyped(this._textField as IBasicGGSTextField);
      }
      
      private function onFocusOutEvent(param1:FocusEvent) : void
      {
         this._textField.focusOut.dispatchTyped(this._textField as IBasicGGSTextField);
      }
      
      private function onClickEvent(param1:MouseEvent) : void
      {
         this._textField.click.dispatchTyped(this._textField as IBasicGGSTextField);
      }
      
      private function onTextEventLinkEvent(param1:TextEvent) : void
      {
         this._textField.htmlLinkClick.dispatchTyped(this._textField as IBasicGGSTextField,param1.text);
      }
      
      public function displayText(param1:String, param2:AbstractTextContentVO = null) : void
      {
         if(Boolean(param2) && param2 is HTMLTextVO)
         {
            this._textField.originalTextField.autoSize = TextFieldAutoSize.NONE;
            this._textField.originalTextField.styleSheet = this.composeStyleSheet((param2 as HTMLTextVO).linkFormats);
            this._textField.originalTextField.htmlText = param1;
         }
         else
         {
            this._textField.originalTextField.text = param1;
         }
         this._textField.model.updateTextDimensionDependentProperties();
      }
      
      private function composeStyleSheet(param1:HTMLLinkFormatsVO) : StyleSheet
      {
         var _loc4_:Object = null;
         var _loc5_:Object = null;
         var _loc6_:Object = null;
         var _loc2_:StyleSheet = new StyleSheet();
         if(param1)
         {
            _loc4_ = new Object();
            _loc4_.textDecoration = param1.linkHoverFormat.textDecoration;
            _loc4_.color = "#" + uint(param1.linkHoverFormat.color).toString(16);
            _loc5_ = new Object();
            _loc5_.textDecoration = param1.linkActiveFormat.textDecoration;
            _loc5_.color = "#" + uint(param1.linkActiveFormat.color).toString(16);
            _loc6_ = new Object();
            _loc6_.textDecoration = param1.linkNormalFormat.textDecoration;
            _loc6_.color = "#" + uint(param1.linkNormalFormat.color).toString(16);
            _loc2_.setStyle("a:hover",_loc4_);
            _loc2_.setStyle("a:active",_loc5_);
            _loc2_.setStyle("a:link",_loc6_);
         }
         var _loc3_:Object = {};
         _loc3_.color = "#" + uint(this._textField.model.color).toString(16);
         _loc3_.fontSize = this._textField.model.size;
         _loc3_.fontFamily = this._currentFontConfig.fontName;
         _loc3_.textAlign = this._textField.model.textAlign;
         _loc2_.setStyle("p",_loc3_);
         return _loc2_;
      }
      
      public function applyFontConfiguration(param1:FontConfigVO) : void
      {
         this.currentFontConfig = param1;
         this.updateTextFormat();
      }
      
      public function activate() : void
      {
         var _loc1_:String = null;
         if(GGSCountryController.instance.currentCountry.isLanguageWrittenRightToLeft)
         {
            this._textField.model.textAlign = this._textField.model.textAlign != GGSTextAlign.LEFT ? this._textField.model.textAlign : GGSTextAlign.RIGHT;
         }
         else
         {
            this._textField.model.textAlign = this._textField.model.textAlignOriginal;
         }
         for each(_loc1_ in this._textField.model.registeredEventListeners)
         {
            this.addEventListenerForEventType(_loc1_);
         }
         this._textField.originalTextField.visible = true;
      }
      
      public function deactivate() : void
      {
         var _loc1_:String = null;
         this._textField.originalTextField.visible = false;
         for each(_loc1_ in this._textField.model.registeredEventListeners)
         {
            this.removeEventListenerForEventType(_loc1_);
         }
      }
      
      public function setFocus() : void
      {
         this._textField.originalTextField.stage.focus = this._textField.originalTextField;
      }
      
      public function updateTabIndex(param1:uint) : void
      {
         this._textField.originalTextField.tabIndex = param1;
      }
      
      public function updateTabEnabled(param1:Boolean) : void
      {
         this._textField.originalTextField.tabEnabled = param1;
      }
      
      public function updateMaxChars(param1:uint) : void
      {
         this._textField.originalTextField.maxChars = param1;
      }
      
      public function updateX(param1:Number) : void
      {
         this._textField.originalTextField.x = param1;
      }
      
      public function updateY(param1:Number) : void
      {
         this._textField.originalTextField.y = param1;
      }
      
      public function updateWidth(param1:Number) : void
      {
         this._textField.originalTextField.width = param1;
      }
      
      public function updateHeight(param1:Number) : void
      {
         this._textField.originalTextField.height = param1;
      }
      
      public function updateScaleX(param1:Number) : void
      {
         this._textField.originalTextField.scaleX = param1;
      }
      
      public function updateScaleY(param1:Number) : void
      {
         this._textField.originalTextField.scaleY = param1;
      }
      
      public function updateRotation(param1:Number) : void
      {
         this._textField.originalTextField.rotation = param1;
      }
      
      public function updateBackground(param1:Boolean) : void
      {
         this._textField.originalTextField.background = param1;
      }
      
      public function updateBackgroundColor(param1:uint) : void
      {
         this._textField.originalTextField.backgroundColor = param1;
      }
      
      public function updateIndent(param1:Number) : void
      {
         if(this._textField.originalTextField.styleSheet)
         {
            return;
         }
         var _loc2_:TextFormat = this._textField.originalTextField.defaultTextFormat;
         _loc2_.indent = param1;
         this._textField.originalTextField.defaultTextFormat = _loc2_;
         this._textField.originalTextField.setTextFormat(_loc2_);
      }
      
      public function get currentFontConfig() : FontConfigVO
      {
         return this._currentFontConfig;
      }
      
      public function set currentFontConfig(param1:FontConfigVO) : void
      {
         if(this._textField.model.color)
         {
            this._currentFontConfig.textFormat.color = this._textField.model.color;
         }
         else
         {
            this._textField.model.color = param1.textFormat.color;
         }
         this._currentFontConfig = param1;
      }
      
      public function dispose() : void
      {
         this._textField.originalTextField.removeEventListener(MouseEvent.CLICK,this.onClickEvent);
         this._textField.originalTextField.removeEventListener(MouseEvent.MOUSE_OVER,this.onMouseOverEvent);
         this._textField.originalTextField.removeEventListener(MouseEvent.MOUSE_OUT,this.onMouseOutEvent);
         this._textField.originalTextField.removeEventListener(KeyboardEvent.KEY_DOWN,this.onKeyDownEvent);
         this._textField.originalTextField.removeEventListener(KeyboardEvent.KEY_UP,this.onKeyUpEvent);
         this._textField.originalTextField.removeEventListener(FocusEvent.FOCUS_OUT,this.onFocusOutEvent);
         this._textField.originalTextField.removeEventListener(FocusEvent.FOCUS_IN,this.onFocusInEvent);
         this._textField.originalTextField.removeEventListener(Event.CHANGE,this.onChangeEvent);
         this._textField.originalTextField.removeEventListener(TextEvent.LINK,this.onTextEventLinkEvent);
         this._textField = null;
         this._currentFontConfig = null;
      }
      
      public function updateDisplayAsPassword(param1:Boolean) : void
      {
         this._textField.originalTextField.displayAsPassword = param1;
      }
      
      public function get containsDefaultTextContent() : Boolean
      {
         var _loc1_:String = this._textField.text;
         if(this._textField.originalTextField.displayAsPassword)
         {
            _loc1_ = TextValide.trimPassword(this._textField.text);
         }
         if(_loc1_ == this._textField.model.textDefault)
         {
            return true;
         }
         return false;
      }
      
      public function updateMultiline(param1:Boolean) : void
      {
         this._textField.originalTextField.multiline = param1;
      }
      
      public function updateWordwrap(param1:Boolean) : void
      {
         this._textField.originalTextField.wordWrap = param1;
      }
      
      public function updateRestrict(param1:String) : void
      {
         this._textField.originalTextField.restrict = param1;
      }
      
      public function get textWidth() : Number
      {
         return this._textField.originalTextField.textWidth;
      }
      
      public function get textHeight() : Number
      {
         return this._textField.originalTextField.textHeight;
      }
      
      public function addEventListenerForEventType(param1:String) : void
      {
         switch(param1)
         {
            case MouseEvent.CLICK:
               this._textField.originalTextField.addEventListener(MouseEvent.CLICK,this.onClickEvent);
               break;
            case FocusEvent.FOCUS_IN:
               this._textField.originalTextField.addEventListener(FocusEvent.FOCUS_IN,this.onFocusInEvent);
               break;
            case FocusEvent.FOCUS_OUT:
               this._textField.originalTextField.addEventListener(FocusEvent.FOCUS_OUT,this.onFocusOutEvent);
               break;
            case KeyboardEvent.KEY_DOWN:
               this._textField.originalTextField.addEventListener(KeyboardEvent.KEY_DOWN,this.onKeyDownEvent);
               break;
            case KeyboardEvent.KEY_UP:
               this._textField.originalTextField.addEventListener(KeyboardEvent.KEY_UP,this.onKeyUpEvent);
               break;
            case MouseEvent.MOUSE_OVER:
               this._textField.originalTextField.addEventListener(MouseEvent.MOUSE_OVER,this.onMouseOverEvent);
               break;
            case MouseEvent.MOUSE_OUT:
               this._textField.originalTextField.addEventListener(MouseEvent.MOUSE_OUT,this.onMouseOutEvent);
               break;
            case HTMLLinkClickSignal.HTML_LINK_CLICK:
               this._textField.originalTextField.addEventListener(TextEvent.LINK,this.onTextEventLinkEvent);
         }
      }
      
      public function removeEventListenerForEventType(param1:String) : void
      {
         switch(param1)
         {
            case MouseEvent.CLICK:
               this._textField.originalTextField.removeEventListener(MouseEvent.CLICK,this.onClickEvent);
               break;
            case FocusEvent.FOCUS_IN:
               this._textField.originalTextField.removeEventListener(FocusEvent.FOCUS_IN,this.onFocusInEvent);
               break;
            case FocusEvent.FOCUS_OUT:
               this._textField.originalTextField.removeEventListener(FocusEvent.FOCUS_OUT,this.onFocusOutEvent);
               break;
            case KeyboardEvent.KEY_DOWN:
               this._textField.originalTextField.removeEventListener(KeyboardEvent.KEY_DOWN,this.onKeyDownEvent);
               break;
            case KeyboardEvent.KEY_UP:
               this._textField.originalTextField.removeEventListener(KeyboardEvent.KEY_UP,this.onKeyUpEvent);
               break;
            case MouseEvent.MOUSE_OVER:
               this._textField.originalTextField.removeEventListener(MouseEvent.MOUSE_OVER,this.onMouseOverEvent);
               break;
            case MouseEvent.MOUSE_OUT:
               this._textField.originalTextField.removeEventListener(MouseEvent.MOUSE_OUT,this.onMouseOutEvent);
               break;
            case HTMLLinkClickSignal.HTML_LINK_CLICK:
               this._textField.originalTextField.removeEventListener(TextEvent.LINK,this.onTextEventLinkEvent);
         }
      }
      
      public function hasEventListenerForEventType(param1:String) : Boolean
      {
         return this._textField.originalTextField.hasEventListener(param1);
      }
      
      public function get caretIndex() : uint
      {
         return this._textField.originalTextField.caretIndex;
      }
      
      public function updateMouseEnabled(param1:Boolean) : void
      {
         this._textField.originalTextField.mouseEnabled = param1;
      }
      
      public function updateVerticalAlign(param1:String) : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         switch(param1)
         {
            case GGSVerticalAlign.MIDDLE:
               _loc2_ = (this._originalHeight - this._textLineMetrics.height * this._textField.originalTextField.numLines) * 0.5;
               _loc3_ = this._originalPosY + _loc2_;
               this._textField.originalTextField.y = _loc3_;
               this._textField.originalTextField.autoSize = TextFieldAutoSize.CENTER;
               break;
            case GGSVerticalAlign.TOP:
         }
      }
      
      public function updateTextAlign(param1:String) : void
      {
         this._currentFontConfig.textFormat.align = param1;
         this.updateTextFormat();
      }
      
      public function setSelection(param1:int, param2:int) : void
      {
         this._textField.originalTextField.setSelection(param1,param2);
      }
      
      public function updateSelectable(param1:Boolean) : void
      {
         this._textField.originalTextField.selectable = param1;
      }
      
      public function updateType(param1:String) : void
      {
         if(param1 == TextFieldType.INPUT)
         {
            this._textField.originalTextField.type = param1;
            this.activateInputFieldBehaviour();
         }
         else if(param1 == TextFieldType.DYNAMIC)
         {
            this._textField.originalTextField.type = param1;
            this.deactivateInputFieldBehaviour();
         }
      }
      
      public function updateSize(param1:Object) : void
      {
         this._currentFontConfig.textFormat.size = param1;
         this.updateTextFormat();
      }
      
      public function updateColor(param1:Object) : void
      {
         this._currentFontConfig.textFormat.color = param1;
         this.updateTextFormat();
      }
      
      private function updateTextFormat() : void
      {
         if(this._textField.originalTextField.styleSheet)
         {
            return;
         }
         this._textField.originalTextField.setTextFormat(this._currentFontConfig.textFormat);
         this._textField.originalTextField.defaultTextFormat = this._currentFontConfig.textFormat;
      }
      
      public function updateVisible(param1:Boolean) : void
      {
         this._textField.originalTextField.visible = param1;
      }
      
      public function set autoSize(param1:String) : void
      {
         this._textField.originalTextField.autoSize = param1;
         this._textField.model.width = this._textField.originalTextField.width;
      }
   }
}

