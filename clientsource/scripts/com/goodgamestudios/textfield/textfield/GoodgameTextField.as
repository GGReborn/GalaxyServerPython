package com.goodgamestudios.textfield.textfield
{
   import com.goodgamestudios.language.countryMapper.GGSCountryController;
   import com.goodgamestudios.language.fontManager.ILanguageFontManager;
   import com.goodgamestudios.textfield.FontConfigVO;
   import com.goodgamestudios.textfield.RuntimeLoadedFontConfigVO;
   import com.goodgamestudios.textfield.textfield.html.HTMLTextCustomVO;
   import com.goodgamestudios.textfield.textfield.html.HTMLTextVO;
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
   import com.goodgamestudios.textfield.textfield.vo.LocalizationVO;
   import com.goodgamestudios.textfield.textfield.vo.LocalizedDateVO;
   import com.goodgamestudios.textfield.textfield.vo.LocalizedNumberVO;
   import com.goodgamestudios.textfield.textfield.vo.NumberVO;
   import com.goodgamestudios.textfield.textfield.vo.TextVO;
   import flash.text.AntiAliasType;
   import flash.text.TextField;
   import mx.logging.ILogger;
   import mx.logging.Log;
   
   public class GoodgameTextField implements IInternalGGSTextField, IBasicGGSTextField
   {
      
      public static const NAME:String = "GoodgameTextField";
      
      private static const LOGGER:ILogger = Log.getLogger(NAME);
      
      protected var _originalTextField:TextField;
      
      private var _availableStrategies:Array = [];
      
      protected var _textStrategy:ITextFieldStrategy;
      
      protected var _textComposer:ITextComposer;
      
      protected var _textContentVO:AbstractTextContentVO;
      
      private var _htmlLinkClickSignal:HTMLLinkClickSignal;
      
      private var _mouseOutSignal:MouseOutSignal;
      
      private var _mouseOverSignal:MouseOverSignal;
      
      private var _keyDownSignal:KeyDownSignal;
      
      private var _keyUpSignal:KeyUpSignal;
      
      protected var _focusOutSignal:FocusOutSignal;
      
      protected var _focusInSignal:FocusInSignal;
      
      private var _clickSignal:ClickSignal;
      
      private var _textInputSignal:TextInputSignal;
      
      protected var _model:GGSTextFieldModel;
      
      private var _loadedFontConfig:FontConfigVO;
      
      private var _originalFontConfig:FontConfigVO;
      
      private var _fontManager:ILanguageFontManager;
      
      public function GoodgameTextField(param1:TextField)
      {
         super();
         this._originalTextField = param1;
         this._originalTextField.antiAliasType = AntiAliasType.ADVANCED;
         this._originalFontConfig = new FontConfigVO();
         this._originalFontConfig.initalize(this._originalTextField);
         this._model = new GGSTextFieldModel(this);
         this.useDefaultStrategy();
      }
      
      public function useTLFStrategy() : void
      {
         if(!this._availableStrategies[1])
         {
            this._availableStrategies[1] = new GGSTextFieldTLFStrategy(this);
         }
         this.activateStrategy(this._availableStrategies[1]);
      }
      
      public function useDefaultStrategy() : void
      {
         if(!this._availableStrategies[0])
         {
            this._availableStrategies[0] = new GGSTextFieldDefaultStrategy(this);
         }
         this.activateStrategy(this._availableStrategies[0]);
      }
      
      private function activateStrategy(param1:ITextFieldStrategy) : void
      {
         if(param1 == this._textStrategy)
         {
            return;
         }
         if(this._textStrategy)
         {
            this._textStrategy.deactivate();
         }
         this._textStrategy = param1;
         this._textStrategy.activate();
         this.updateStrategyListeners();
      }
      
      protected function updateStrategyListeners() : void
      {
      }
      
      private function onSignalRemoved(param1:String) : void
      {
         if(this._textStrategy.hasEventListenerForEventType(param1))
         {
            this._model.removeRegisteredEventListener(param1);
            this._textStrategy.removeEventListenerForEventType(param1);
         }
      }
      
      private function onSignalAdded(param1:String) : void
      {
         if(!this._textStrategy.hasEventListenerForEventType(param1))
         {
            this._model.addRegisteredEventListener(param1);
            this._textStrategy.addEventListenerForEventType(param1);
         }
      }
      
      public function get click() : ClickSignal
      {
         if(!this._clickSignal)
         {
            this._clickSignal = new ClickSignal();
            this._clickSignal.removed = this.onSignalRemoved;
            this._clickSignal.added = this.onSignalAdded;
         }
         return this._clickSignal;
      }
      
      public function get keyDown() : KeyDownSignal
      {
         if(!this._keyDownSignal)
         {
            this._keyDownSignal = new KeyDownSignal();
            this._keyDownSignal.removed = this.onSignalRemoved;
            this._keyDownSignal.added = this.onSignalAdded;
         }
         return this._keyDownSignal;
      }
      
      public function get keyUp() : KeyUpSignal
      {
         if(!this._keyUpSignal)
         {
            this._keyUpSignal = new KeyUpSignal();
            this._keyUpSignal.removed = this.onSignalRemoved;
            this._keyUpSignal.added = this.onSignalAdded;
         }
         return this._keyUpSignal;
      }
      
      public function get mouseOver() : MouseOverSignal
      {
         if(!this._mouseOverSignal)
         {
            this._mouseOverSignal = new MouseOverSignal();
            this._mouseOverSignal.removed = this.onSignalRemoved;
            this._mouseOverSignal.added = this.onSignalAdded;
         }
         return this._mouseOverSignal;
      }
      
      public function get mouseOut() : MouseOutSignal
      {
         if(!this._mouseOutSignal)
         {
            this._mouseOutSignal = new MouseOutSignal();
            this._mouseOutSignal.removed = this.onSignalRemoved;
            this._mouseOutSignal.added = this.onSignalAdded;
         }
         return this._mouseOutSignal;
      }
      
      public function get focusIn() : FocusInSignal
      {
         if(!this._focusInSignal)
         {
            this._focusInSignal = new FocusInSignal();
            this._focusInSignal.removed = this.onSignalRemoved;
            this._focusInSignal.added = this.onSignalAdded;
         }
         return this._focusInSignal;
      }
      
      public function get focusOut() : FocusOutSignal
      {
         if(!this._focusOutSignal)
         {
            this._focusOutSignal = new FocusOutSignal();
            this._focusOutSignal.removed = this.onSignalRemoved;
            this._focusOutSignal.added = this.onSignalAdded;
         }
         return this._focusOutSignal;
      }
      
      public function get htmlLinkClick() : HTMLLinkClickSignal
      {
         if(!this._htmlLinkClickSignal)
         {
            this._htmlLinkClickSignal = new HTMLLinkClickSignal();
            this._htmlLinkClickSignal.removed = this.onSignalRemoved;
            this._htmlLinkClickSignal.added = this.onSignalAdded;
         }
         return this._htmlLinkClickSignal;
      }
      
      public function get textInput() : TextInputSignal
      {
         if(!this._textInputSignal)
         {
            this._textInputSignal = new TextInputSignal();
            this._textInputSignal.removed = this.onSignalRemoved;
            this._textInputSignal.added = this.onSignalAdded;
         }
         return this._textInputSignal;
      }
      
      public function displayText() : void
      {
         if(this._textContentVO is HTMLTextVO)
         {
            this._textStrategy.displayText(this._model.text,this._textContentVO);
            return;
         }
         var _loc1_:String = this._model.text;
         if(!isNaN(this._model.maxChars) && this._model.maxChars > 0)
         {
            _loc1_ = this._model.text.slice(0,this._model.maxChars);
         }
         if(_loc1_ === null)
         {
            _loc1_ = "";
         }
         this._textStrategy.displayText(_loc1_);
      }
      
      private function resolveTextContent(param1:AbstractTextContentVO) : void
      {
         var _loc2_:HTMLTextVO = null;
         var _loc3_:uint = 0;
         var _loc4_:LocalizationVO = null;
         var _loc5_:LocalizationVO = null;
         var _loc6_:LocalizationVO = null;
         if(param1 is LocalizationVO)
         {
            this._model.text = this._textComposer.retrieveLocalizedText(param1 as LocalizationVO);
         }
         else if(param1 is LocalizedNumberVO)
         {
            this._model.text = this._textComposer.retrieveLocalizedNumber(param1 as LocalizedNumberVO);
         }
         else if(param1 is TextVO)
         {
            this._model.text = (param1 as TextVO).stringValue;
         }
         else if(param1 is NumberVO)
         {
            this._model.text = String((param1 as NumberVO).numberValue);
         }
         else if(param1 is LocalizedDateVO)
         {
            this._model.text = (param1 as LocalizedDateVO).getDate();
         }
         else if(param1 is HTMLTextCustomVO)
         {
            _loc2_ = param1 as HTMLTextCustomVO;
            if(!_loc2_.appendText)
            {
               _loc3_ = 0;
               if(_loc2_.localizationVOList.length > _loc2_.maxChilds)
               {
                  _loc3_ = uint(_loc2_.localizationVOList.length - _loc2_.maxChilds);
               }
               while(_loc3_ < _loc2_.localizationVOList.length)
               {
                  _loc4_ = _loc2_.localizationVOList[_loc3_];
                  this._model.htmlText.appendChild(this._textComposer.parseBBCodeToFlashHTMLCode(this._textComposer.retrieveLocalizedText(_loc4_)));
                  _loc3_++;
               }
            }
            else
            {
               _loc5_ = _loc2_.localizationVOList[_loc2_.localizationVOList.length - 1];
               this._model.htmlText.appendChild(this._textComposer.parseBBCodeToFlashHTMLCode(this._textComposer.retrieveLocalizedText(_loc5_)));
            }
            if(this._model.htmlText.children().length() > _loc2_.maxChilds)
            {
               delete this._model.htmlText.children()[0];
            }
            this._model.text = this._model.htmlText.toString();
         }
         else if(param1 is HTMLTextVO)
         {
            _loc2_ = param1 as HTMLTextVO;
            while(this._model.htmlText.children().length() > 0)
            {
               delete this._model.htmlText.children()[0];
            }
            for each(_loc6_ in _loc2_.localizationVOList)
            {
               this._model.htmlText.appendChild(this._textComposer.parseGGSLinksToFlashHTMLTextLinks(this._textComposer.retrieveLocalizedText(_loc6_)));
            }
            this._model.text = this._model.htmlText.toString();
         }
      }
      
      public function applyFontConfiguration(param1:FontConfigVO) : void
      {
         this._textStrategy.applyFontConfiguration(param1);
      }
      
      public function set color(param1:Object) : void
      {
         this._model.color = param1;
      }
      
      public function get color() : Object
      {
         return this._model.color;
      }
      
      public function get originalTextField() : TextField
      {
         return this._originalTextField;
      }
      
      public function unregister() : void
      {
         var _loc1_:ITextFieldStrategy = null;
         if(this.currentFontConfig == this._loadedFontConfig)
         {
            this.applyFontConfiguration(this._originalFontConfig);
            this._originalTextField.y = this._originalFontConfig.yPosOriginal;
         }
         if(this._clickSignal)
         {
            this._clickSignal.removeAll();
            this._clickSignal = null;
         }
         if(this._focusInSignal)
         {
            this._focusInSignal.removeAll();
            this._focusInSignal = null;
         }
         if(this._focusOutSignal)
         {
            this._focusOutSignal.removeAll();
            this._focusOutSignal = null;
         }
         if(this._keyDownSignal)
         {
            this._keyDownSignal.removeAll();
            this._keyDownSignal = null;
         }
         if(this._mouseOverSignal)
         {
            this._mouseOverSignal.removeAll();
            this._mouseOverSignal = null;
         }
         if(this._mouseOutSignal)
         {
            this._mouseOutSignal.removeAll();
            this._mouseOutSignal = null;
         }
         if(this._htmlLinkClickSignal)
         {
            this._htmlLinkClickSignal.removeAll();
            this._htmlLinkClickSignal = null;
         }
         if(this._textInputSignal)
         {
            this._textInputSignal.removeAll();
            this._textInputSignal = null;
         }
         for each(_loc1_ in this._availableStrategies)
         {
            _loc1_.dispose();
            _loc1_ = null;
         }
         this._availableStrategies = null;
         this._textStrategy = null;
         this._originalTextField.visible = this._originalFontConfig.visible;
         this._originalTextField = null;
         this._textComposer = null;
         this._fontManager = null;
         this._originalFontConfig.dispose();
         this._originalFontConfig = null;
         if(this._loadedFontConfig)
         {
            this._loadedFontConfig.dispose();
            this._loadedFontConfig = null;
         }
         if(this._textContentVO)
         {
            this._textContentVO.dispose();
            this._textContentVO = null;
         }
         this._model.dispose();
         this._model = null;
      }
      
      public function get originalFontConfig() : FontConfigVO
      {
         return this._originalFontConfig;
      }
      
      public function get loadedFontConfig() : FontConfigVO
      {
         return this._loadedFontConfig as FontConfigVO;
      }
      
      public function set loadedFontConfig(param1:FontConfigVO) : void
      {
         this._loadedFontConfig = param1;
      }
      
      public function set autoSize(param1:String) : void
      {
         this._model.autoSize = param1;
      }
      
      public function get uid() : Number
      {
         return this._model.uid;
      }
      
      public function get x() : Number
      {
         return this._model.x;
      }
      
      public function set x(param1:Number) : void
      {
         this._model.x = param1;
      }
      
      public function get y() : Number
      {
         return this._model.y;
      }
      
      public function set y(param1:Number) : void
      {
         this._model.y = param1;
      }
      
      public function get width() : Number
      {
         return this._model.width;
      }
      
      public function set width(param1:Number) : void
      {
         this._model.width = param1;
      }
      
      public function get height() : Number
      {
         return this._model.height;
      }
      
      public function set height(param1:Number) : void
      {
         this._model.height = param1;
      }
      
      public function set text(param1:String) : void
      {
         this._model.text = param1;
         this.displayText();
      }
      
      public function get text() : String
      {
         return this._model.text;
      }
      
      public function set textComposer(param1:ITextComposer) : void
      {
         this._textComposer = param1;
      }
      
      public function get textComposer() : ITextComposer
      {
         return this._textComposer;
      }
      
      public function get currentFontConfig() : FontConfigVO
      {
         return this._textStrategy.currentFontConfig;
      }
      
      public function set data(param1:Object) : void
      {
         this._model.data = param1;
      }
      
      public function get data() : Object
      {
         return this._model.data;
      }
      
      public function setFocus() : void
      {
         this._textStrategy.setFocus();
      }
      
      public function set tabIndex(param1:uint) : void
      {
         this._model.tabIndex = param1;
      }
      
      public function get tabIndex() : uint
      {
         return this._model.tabIndex;
      }
      
      public function set tabEnabled(param1:Boolean) : void
      {
         this._model.tabEnabled = param1;
      }
      
      public function get tabEnabled() : Boolean
      {
         return this._model.tabEnabled;
      }
      
      public function set maxChars(param1:uint) : void
      {
         this._model.maxChars = param1;
         this.displayText();
      }
      
      public function get textContentVO() : AbstractTextContentVO
      {
         if(!this._textContentVO)
         {
            return null;
         }
         this._textContentVO.propertyChanged.add(this.onTextContentVOChanged);
         return this._textContentVO;
      }
      
      public function set textContentVO(param1:AbstractTextContentVO) : void
      {
         this._textContentVO = param1;
         if(!this._textContentVO.triggerUpdate)
         {
            return;
         }
         this.displayLocalizedText(GGSCountryController.instance.currentCountry.ggsLanguageCode,this._textContentVO);
      }
      
      private function onTextContentVOChanged() : void
      {
         if(!this._textContentVO.triggerUpdate)
         {
            return;
         }
         this.displayLocalizedText(GGSCountryController.instance.currentCountry.ggsLanguageCode,this._textContentVO);
      }
      
      public function set fontManager(param1:ILanguageFontManager) : void
      {
         this._fontManager = param1;
      }
      
      public function displayLocalizedText(param1:String, param2:AbstractTextContentVO = null) : void
      {
         var _loc4_:Boolean = false;
         if(param2)
         {
            this._textContentVO = param2;
         }
         if(!this._textContentVO.triggerUpdate)
         {
            return;
         }
         this.resolveTextContent(param2);
         var _loc3_:FontConfigVO = this._fontManager.retrieveFontConfiguration(this,param1);
         if(_loc3_ !== this.textStrategy.currentFontConfig)
         {
            _loc4_ = true;
            this.chooseTextRenderingStrategy(param1,_loc3_);
            this.applyFontConfiguration(_loc3_);
         }
         this.displayText();
         this.updateProperties(_loc4_);
      }
      
      public function updateProperties(param1:Boolean = false) : void
      {
         if(!this._model.initialized || param1)
         {
            this._model.updateAllProperties(true);
            this._model.initialized = true;
         }
      }
      
      protected function chooseTextRenderingStrategy(param1:String, param2:FontConfigVO) : void
      {
         if(param1 == "ar" && param2 is RuntimeLoadedFontConfigVO)
         {
            this.useTLFStrategy();
         }
         else
         {
            this.useDefaultStrategy();
         }
      }
      
      public function get multiline() : Boolean
      {
         return this._model.multiline;
      }
      
      public function set multiline(param1:Boolean) : void
      {
         this._model.multiline = param1;
      }
      
      public function get restrict() : String
      {
         return this._model.restrict;
      }
      
      public function set restrict(param1:String) : void
      {
         this._model.restrict = param1;
      }
      
      public function get wordwrap() : Boolean
      {
         return this._model.wordwrap;
      }
      
      public function set wordwrap(param1:Boolean) : void
      {
         this._model.wordwrap = param1;
      }
      
      public function get textWidth() : Number
      {
         return this._textStrategy.textWidth;
      }
      
      public function get textHeight() : Number
      {
         return this._textStrategy.textHeight;
      }
      
      public function get caretIndex() : uint
      {
         return this._textStrategy.caretIndex;
      }
      
      public function set mouseEnabled(param1:Boolean) : void
      {
         this._model.mouseEnabled = param1;
      }
      
      public function get mouseEnabled() : Boolean
      {
         return this._model.mouseEnabled;
      }
      
      public function set verticalAlign(param1:String) : void
      {
         this._model.verticalAlign = param1;
      }
      
      public function set textAlign(param1:String) : void
      {
         this._model.textAlign = param1;
      }
      
      public function setSelection(param1:int, param2:int) : void
      {
         this._textStrategy.setSelection(param1,param2);
      }
      
      public function get selectable() : Boolean
      {
         return this._model.selectable;
      }
      
      public function set selectable(param1:Boolean) : void
      {
         this._model.selectable = param1;
      }
      
      public function set type(param1:String) : void
      {
         this._model.type = param1;
      }
      
      public function get type() : String
      {
         return this._model.type;
      }
      
      public function get size() : Object
      {
         return this._model.size;
      }
      
      public function set size(param1:Object) : void
      {
         this._model.size = param1;
      }
      
      public function get model() : GGSTextFieldModel
      {
         return this._model;
      }
      
      public function get visible() : Boolean
      {
         return this._model.visible;
      }
      
      public function set visible(param1:Boolean) : void
      {
         this._model.visible = param1;
      }
      
      public function get scaleX() : Number
      {
         return this._model.scaleX;
      }
      
      public function set scaleX(param1:Number) : void
      {
         this._model.scaleX = param1;
      }
      
      public function get scaleY() : Number
      {
         return this._model.scaleY;
      }
      
      public function set scaleY(param1:Number) : void
      {
         this._model.scaleY = param1;
      }
      
      public function get rotation() : Number
      {
         return this._model.rotation;
      }
      
      public function set rotation(param1:Number) : void
      {
         this._model.rotation = param1;
      }
      
      public function get background() : Boolean
      {
         return this._model.background;
      }
      
      public function set background(param1:Boolean) : void
      {
         this._model.background = param1;
      }
      
      public function get backgroundColor() : uint
      {
         return this._model.backgroundColor;
      }
      
      public function set backgroundColor(param1:uint) : void
      {
         this._model.backgroundColor = param1;
      }
      
      public function clearText() : void
      {
         this.text = "";
      }
      
      public function restoreTextContent() : void
      {
         this.displayText();
      }
      
      public function set indent(param1:Number) : void
      {
         this._model.indent = param1;
      }
      
      public function get textStrategy() : ITextFieldStrategy
      {
         return this._textStrategy;
      }
   }
}

