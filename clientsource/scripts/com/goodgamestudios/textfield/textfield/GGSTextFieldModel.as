package com.goodgamestudios.textfield.textfield
{
   import com.goodgamestudios.textfield.textfield.constants.GGSVerticalAlign;
   import flash.text.TextField;
   
   public class GGSTextFieldModel
   {
      
      private var _uid:Number;
      
      public var initialized:Boolean;
      
      private var _registeredEventListeners:Array;
      
      private var _internalTextField:IInternalGGSTextField;
      
      private var _text:String;
      
      private var _textDefault:String;
      
      private var _htmlText:XML;
      
      private var _x:Number;
      
      private var _y:Number;
      
      private var _width:Number;
      
      private var _height:Number;
      
      private var _visible:Boolean;
      
      private var _scaleX:Number;
      
      private var _scaleY:Number;
      
      private var _rotation:Number;
      
      private var _background:Boolean;
      
      private const _backgroundDefault:Boolean = false;
      
      private var _backgroundColor:uint;
      
      private var _multiline:Boolean;
      
      private const _multilineDefault:Boolean = false;
      
      private var _wordwrap:Boolean;
      
      private const _wordwrapDefault:Boolean = false;
      
      private var _restrict:String;
      
      private const _restrictDefault:String = null;
      
      private var _displayAsPassword:Boolean;
      
      private var _tabIndex:uint;
      
      private var _tabEnabled:Boolean;
      
      private var _maxChars:uint;
      
      private var _selectable:Boolean;
      
      private var _type:String;
      
      private const _typeDefault:String = "dynamic";
      
      private var _mouseEnabled:Boolean;
      
      private var _color:Object;
      
      private var _size:Object;
      
      private var _verticalAlign:String;
      
      private var _textAlign:String;
      
      private var _textAlignOriginal:String;
      
      private var _indent:Number;
      
      private var _data:Object;
      
      public function GGSTextFieldModel(param1:IInternalGGSTextField)
      {
         super();
         this._uid = Math.round(Math.random() * 10000);
         this._registeredEventListeners = [];
         this._internalTextField = param1;
         var _loc2_:TextField = param1.originalTextField;
         this._x = _loc2_.x;
         this._y = _loc2_.y;
         this._width = _loc2_.width;
         this._height = _loc2_.height;
         this._visible = _loc2_.visible;
         this._scaleX = _loc2_.scaleX;
         this._scaleY = _loc2_.scaleY;
         this._rotation = _loc2_.rotation;
         this._background = _loc2_.background;
         this._backgroundColor = _loc2_.backgroundColor;
         this._text = _loc2_.text;
         this._multiline = _loc2_.multiline;
         this._restrict = _loc2_.restrict;
         this._wordwrap = _loc2_.wordWrap;
         this._displayAsPassword = _loc2_.displayAsPassword;
         this._tabIndex = _loc2_.tabIndex;
         this._tabEnabled = _loc2_.tabEnabled;
         this._maxChars = _loc2_.maxChars;
         this._selectable = false;
         this._type = _loc2_.type;
         this._mouseEnabled = _loc2_.mouseEnabled;
         this._color = _loc2_.defaultTextFormat.color;
         this._textAlign = _loc2_.defaultTextFormat.align;
         this._textAlignOriginal = _loc2_.defaultTextFormat.align;
         this._indent = Number(_loc2_.defaultTextFormat.indent);
         this._verticalAlign = GGSVerticalAlign.TOP;
      }
      
      public function dispose() : void
      {
         this._internalTextField = null;
         this._data = null;
         this._registeredEventListeners = null;
         this._color = null;
         this._size = null;
      }
      
      public function updateAllProperties(param1:Boolean = false) : void
      {
         if(param1)
         {
            this.updateX();
            this.updateY();
            this.updateWidth();
            this.updateHeight();
            this.updateVisible();
            this.updateScaleX();
            this.updateScaleY();
            this.updateRotation();
            if(this._background != this._backgroundDefault)
            {
               this.updateBackground();
            }
            this.updateBackgroundColor();
            this.updateMultiline();
            if(this._restrict != this._restrictDefault)
            {
               this.updateRestrict();
            }
            this.updateWordwrap();
            this.updateDisplayAsPassword();
            this.updateTabIndex();
            this.updateTabEnabled();
            this.updateMaxChars();
            this.updateSelectable();
            if(this._type != this._typeDefault)
            {
               this.updateType();
            }
            this.updateMouseEnabled();
            this.updateColor();
            this.updateSize();
            this.updateTextAlign();
            this.updateVerticalAlign();
            this.updateIndent();
         }
         else
         {
            this.updateX();
            this.updateY();
            this.updateWidth();
            this.updateHeight();
            this.updateVisible();
            this.updateScaleX();
            this.updateScaleY();
            this.updateRotation();
            this.updateBackground();
            this.updateBackgroundColor();
            this.updateMultiline();
            this.updateRestrict();
            this.updateWordwrap();
            this.updateDisplayAsPassword();
            this.updateTabIndex();
            this.updateTabEnabled();
            this.updateMaxChars();
            this.updateSelectable();
            this.updateType();
            this.updateMouseEnabled();
            this.updateColor();
            this.updateSize();
            this.updateTextAlign();
            this.updateVerticalAlign();
            this.updateIndent();
         }
      }
      
      public function updateTextDimensionDependentProperties() : void
      {
         this.updateVerticalAlign();
      }
      
      public function toString() : String
      {
         return "text: " + this._text + ", textDefault: " + this._textDefault + ", visible: " + this._visible + ", multiline: " + this._multiline + ", wordWrap: " + this._wordwrap;
      }
      
      public function get text() : String
      {
         return this._text;
      }
      
      public function set text(param1:String) : void
      {
         this._text = param1;
      }
      
      public function get textDefault() : String
      {
         return this._textDefault;
      }
      
      public function set textDefault(param1:String) : void
      {
         this._textDefault = param1;
      }
      
      public function get htmlText() : XML
      {
         if(!this._htmlText)
         {
            this._htmlText = <content></content>;
         }
         return this._htmlText;
      }
      
      public function set htmlText(param1:XML) : void
      {
         this._htmlText = param1;
      }
      
      public function get x() : Number
      {
         return this._x;
      }
      
      public function set x(param1:Number) : void
      {
         this._x = param1;
         this.updateX();
      }
      
      private function updateX() : void
      {
         this._internalTextField.textStrategy.updateX(this._x);
      }
      
      public function get y() : Number
      {
         return this._y;
      }
      
      public function set y(param1:Number) : void
      {
         this._y = param1;
         this.updateY();
      }
      
      private function updateY() : void
      {
         this._internalTextField.textStrategy.updateY(this._y + this._internalTextField.currentFontConfig.yOffset);
      }
      
      public function get width() : Number
      {
         return this._width;
      }
      
      public function set width(param1:Number) : void
      {
         this._width = param1;
         this.updateWidth();
      }
      
      private function updateWidth() : void
      {
         this._internalTextField.textStrategy.updateWidth(this._width);
      }
      
      public function get height() : Number
      {
         return this._height;
      }
      
      public function set height(param1:Number) : void
      {
         this._height = param1;
         this.updateHeight();
      }
      
      private function updateScaleX() : void
      {
         this._internalTextField.textStrategy.updateScaleX(this._scaleX);
      }
      
      public function get scaleX() : Number
      {
         return this._scaleX;
      }
      
      public function set scaleX(param1:Number) : void
      {
         this._scaleX = param1;
         this.updateScaleX();
      }
      
      private function updateScaleY() : void
      {
         this._internalTextField.textStrategy.updateScaleY(this._scaleY);
      }
      
      public function get scaleY() : Number
      {
         return this._scaleY;
      }
      
      public function set scaleY(param1:Number) : void
      {
         this._scaleY = param1;
         this.updateScaleY();
      }
      
      private function updateRotation() : void
      {
         this._internalTextField.textStrategy.updateRotation(this._rotation);
      }
      
      public function get rotation() : Number
      {
         return this._rotation;
      }
      
      public function set rotation(param1:Number) : void
      {
         this._rotation = param1;
         this.updateRotation();
      }
      
      private function updateBackground() : void
      {
         this._internalTextField.textStrategy.updateBackground(this._background);
      }
      
      public function get background() : Boolean
      {
         return this._background;
      }
      
      public function set background(param1:Boolean) : void
      {
         this._background = param1;
         this.updateBackground();
      }
      
      private function updateBackgroundColor() : void
      {
         this._internalTextField.textStrategy.updateBackgroundColor(this._backgroundColor);
      }
      
      public function get backgroundColor() : uint
      {
         return this._backgroundColor;
      }
      
      public function set backgroundColor(param1:uint) : void
      {
         this._backgroundColor = param1;
         this.updateBackgroundColor();
      }
      
      public function get indent() : Number
      {
         return this._indent;
      }
      
      public function set indent(param1:Number) : void
      {
         this._indent = param1;
         this.updateIndent();
      }
      
      private function updateIndent() : void
      {
         this._internalTextField.textStrategy.updateIndent(this._indent);
      }
      
      private function updateHeight() : void
      {
         this._internalTextField.textStrategy.updateHeight(this._height);
      }
      
      public function get visible() : Boolean
      {
         return this._visible;
      }
      
      public function set visible(param1:Boolean) : void
      {
         this._visible = param1;
         this.updateVisible();
      }
      
      private function updateVisible() : void
      {
         this._internalTextField.textStrategy.updateVisible(this._visible);
      }
      
      public function get multiline() : Boolean
      {
         return this._multiline;
      }
      
      public function set multiline(param1:Boolean) : void
      {
         this._multiline = param1;
         this.updateMultiline();
      }
      
      private function updateMultiline() : void
      {
         this._internalTextField.textStrategy.updateMultiline(this._multiline);
      }
      
      public function get restrict() : String
      {
         return this._restrict;
      }
      
      public function set restrict(param1:String) : void
      {
         this._restrict = param1;
         this.updateRestrict();
      }
      
      private function updateRestrict() : void
      {
         this._internalTextField.textStrategy.updateRestrict(this._restrict);
      }
      
      public function get wordwrap() : Boolean
      {
         return this._wordwrap;
      }
      
      public function set wordwrap(param1:Boolean) : void
      {
         this._wordwrap = param1;
         this.updateWordwrap();
      }
      
      private function updateWordwrap() : void
      {
         this._internalTextField.textStrategy.updateWordwrap(this._wordwrap);
      }
      
      public function get displayAsPassword() : Boolean
      {
         return this._displayAsPassword;
      }
      
      public function set displayAsPassword(param1:Boolean) : void
      {
         this._displayAsPassword = param1;
         this.updateDisplayAsPassword();
      }
      
      private function updateDisplayAsPassword() : void
      {
         this._internalTextField.textStrategy.updateDisplayAsPassword(this._displayAsPassword);
      }
      
      public function get tabIndex() : uint
      {
         return this._tabIndex;
      }
      
      public function set tabIndex(param1:uint) : void
      {
         this._tabIndex = param1;
         this.updateTabIndex();
      }
      
      private function updateTabIndex() : void
      {
         this._internalTextField.textStrategy.updateTabIndex(this._tabIndex);
      }
      
      public function get tabEnabled() : Boolean
      {
         return this._tabEnabled;
      }
      
      public function set tabEnabled(param1:Boolean) : void
      {
         this._tabEnabled = param1;
         this.updateTabEnabled();
      }
      
      private function updateTabEnabled() : void
      {
         this._internalTextField.textStrategy.updateTabEnabled(this._tabEnabled);
      }
      
      public function get maxChars() : uint
      {
         return this._maxChars;
      }
      
      public function set maxChars(param1:uint) : void
      {
         this._maxChars = param1;
         this.updateMaxChars();
      }
      
      private function updateMaxChars() : void
      {
         this._internalTextField.textStrategy.updateMaxChars(this._maxChars);
      }
      
      public function get selectableDefault() : Boolean
      {
         return false;
      }
      
      public function get selectable() : Boolean
      {
         return this._selectable;
      }
      
      public function set selectable(param1:Boolean) : void
      {
         this._selectable = param1;
         this.updateSelectable();
      }
      
      private function updateSelectable() : void
      {
         this._internalTextField.textStrategy.updateSelectable(this._selectable);
      }
      
      public function get type() : String
      {
         return this._type;
      }
      
      public function set type(param1:String) : void
      {
         if(this.initialized && this._type == param1)
         {
            return;
         }
         this._type = param1;
         this.updateType();
      }
      
      private function updateType() : void
      {
         this._internalTextField.textStrategy.updateType(this._type);
      }
      
      public function get mouseEnabled() : Boolean
      {
         return this._mouseEnabled;
      }
      
      public function set mouseEnabled(param1:Boolean) : void
      {
         this._mouseEnabled = param1;
         this.updateMouseEnabled();
      }
      
      private function updateMouseEnabled() : void
      {
         this._internalTextField.textStrategy.updateMouseEnabled(this._mouseEnabled);
      }
      
      public function get color() : Object
      {
         return this._color;
      }
      
      public function set color(param1:Object) : void
      {
         this._color = param1;
         this.updateColor();
      }
      
      private function updateColor() : void
      {
         if(this._internalTextField.currentFontConfig.debug)
         {
            this._internalTextField.textStrategy.updateColor(this._internalTextField.currentFontConfig.debugColor);
         }
         else
         {
            this._internalTextField.textStrategy.updateColor(this._color);
         }
      }
      
      public function get size() : Object
      {
         return this._size;
      }
      
      public function set size(param1:Object) : void
      {
         this._size = param1;
         this.updateSize();
      }
      
      private function updateSize() : void
      {
         if(!this._size)
         {
            return;
         }
         this._internalTextField.textStrategy.updateSize(this._size);
      }
      
      public function get verticalAlign() : String
      {
         return this._verticalAlign;
      }
      
      public function set verticalAlign(param1:String) : void
      {
         this._verticalAlign = param1;
         this.updateVerticalAlign();
      }
      
      private function updateVerticalAlign() : void
      {
         this._internalTextField.textStrategy.updateVerticalAlign(this._verticalAlign);
      }
      
      public function get textAlign() : String
      {
         return this._textAlign;
      }
      
      public function set textAlign(param1:String) : void
      {
         this._textAlign = param1;
         this.updateTextAlign();
      }
      
      private function updateTextAlign() : void
      {
         this._internalTextField.textStrategy.updateTextAlign(this._textAlign);
      }
      
      public function get textAlignOriginal() : String
      {
         return this._textAlignOriginal;
      }
      
      public function get data() : Object
      {
         if(!this._data)
         {
            this._data = {};
         }
         return this._data;
      }
      
      public function set data(param1:Object) : void
      {
         this._data = param1;
      }
      
      public function addRegisteredEventListener(param1:String) : void
      {
         this._registeredEventListeners.push(param1);
      }
      
      public function removeRegisteredEventListener(param1:String) : void
      {
         var _loc2_:int = int(this._registeredEventListeners.indexOf(param1));
         if(_loc2_ > -1)
         {
            this._registeredEventListeners.splice(_loc2_,1);
         }
      }
      
      public function get registeredEventListeners() : Array
      {
         return this._registeredEventListeners;
      }
      
      public function set autoSize(param1:String) : void
      {
         this._internalTextField.textStrategy.autoSize = param1;
      }
      
      public function get uid() : Number
      {
         return this._uid;
      }
   }
}

