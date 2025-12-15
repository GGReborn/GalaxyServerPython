package com.goodgamestudios.textfield.textfield
{
   import com.goodgamestudios.textfield.FontConfigVO;
   import com.goodgamestudios.textfield.textfield.constants.GGSLineBreak;
   import com.goodgamestudios.textfield.textfield.constants.GGSTextAlign;
   import com.goodgamestudios.textfield.textfield.html.HTMLTextVO;
   import com.goodgamestudios.textfield.textfield.signals.HTMLLinkClickSignal;
   import com.goodgamestudios.textfield.textfield.vo.AbstractTextContentVO;
   import com.goodgamestudios.textfield.tlf.TLFFormatUtil;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.FocusEvent;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.events.TextEvent;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFieldType;
   import flash.text.TextFormat;
   import flash.utils.getDefinitionByName;
   
   public class GGSTextFieldTLFStrategy implements ITextFieldStrategy
   {
      
      public static const NAME:String = "GGSTextFieldTLFStrategy";
      
      private static const PASSWORD_REPLACE_CHARACTER:String = "*";
      
      private var _textField:IInternalGGSTextField;
      
      private var _textFlowClass:Class;
      
      private var _textFormatFormatClass:Class;
      
      private var _textFlow:Object;
      
      private var _selectionEventClass:Class;
      
      private var _compositionCompleteEventClass:Class;
      
      private var _flowOperationEventClass:Class;
      
      private var _containerControllerClass:Class;
      
      private var _containerController:Object;
      
      private var _container:Sprite;
      
      private var _paragraph:Object;
      
      private var _span:Object;
      
      private var _iEditManagerClass:Class;
      
      private var _editManagerClass:Class;
      
      private var _editManager:Object;
      
      private var _customEditManager:Object;
      
      private var _selectionManagerClass:Class;
      
      private var _selectionManager:Object;
      
      private var _currentFontConfig:FontConfigVO;
      
      private var _passwordText:String = "";
      
      private var _inputBehaviourInitialized:Boolean;
      
      private var _spanClass:Class;
      
      private var _paragraphClass:Class;
      
      private var _textConverterClass:Class;
      
      private var _flowElementMouseEventClass:Class;
      
      private var _linkElementClass:Class;
      
      private var _deleteTextOperationClass:Class;
      
      private var _insertTextOperationClass:Class;
      
      private var _pasteOperationClass:Class;
      
      private var _cutOperationClass:Class;
      
      private var _displayAsPassword:Boolean;
      
      private var _restrict:String;
      
      private var _restrictRegExp:RegExp;
      
      private var _background:Shape;
      
      private var _htmlTextFlowCreate:Boolean;
      
      public function GGSTextFieldTLFStrategy(param1:IInternalGGSTextField)
      {
         super();
         this._textField = param1;
         this._currentFontConfig = this._textField.originalFontConfig;
         this.createTLFCopy();
      }
      
      private function createTLFCopy() : void
      {
         var debugOriginalTextFieldName:String = this._textField.originalTextField ? this._textField.originalTextField.name : " Original TextField is NULL";
         try
         {
            this._container = new Sprite();
            this._textField.originalTextField.parent.addChild(this._container);
            this._container.filters = this._textField.originalTextField.filters;
         }
         catch(e:TypeError)
         {
         }
         try
         {
            this._iEditManagerClass = getDefinitionByName("flashx.textLayout.edit.IEditManager") as Class;
            this._selectionManagerClass = getDefinitionByName("flashx.textLayout.edit.SelectionManager") as Class;
            this._editManagerClass = getDefinitionByName("flashx.textLayout.edit.EditManager") as Class;
            this._textConverterClass = getDefinitionByName("flashx.textLayout.conversion.TextConverter") as Class;
            this._linkElementClass = getDefinitionByName("flashx.textLayout.elements.LinkElement") as Class;
            this._textFormatFormatClass = getDefinitionByName("flashx.textLayout.formats.TextLayoutFormat") as Class;
            this._selectionEventClass = getDefinitionByName("flashx.textLayout.events.SelectionEvent") as Class;
            this._compositionCompleteEventClass = getDefinitionByName("flashx.textLayout.events.CompositionCompleteEvent") as Class;
            this._flowOperationEventClass = getDefinitionByName("flashx.textLayout.events.FlowOperationEvent") as Class;
            this._flowElementMouseEventClass = getDefinitionByName("flashx.textLayout.events.FlowElementMouseEvent") as Class;
            this._textFlowClass = getDefinitionByName("flashx.textLayout.elements.TextFlow") as Class;
            this._textFlow = new this._textFlowClass();
            this._deleteTextOperationClass = getDefinitionByName("flashx.textLayout.operations.DeleteTextOperation") as Class;
            this._insertTextOperationClass = getDefinitionByName("flashx.textLayout.operations.InsertTextOperation") as Class;
            this._pasteOperationClass = getDefinitionByName("flashx.textLayout.operations.PasteOperation") as Class;
            this._cutOperationClass = getDefinitionByName("flashx.textLayout.operations.CutOperation") as Class;
            this._paragraphClass = getDefinitionByName("flashx.textLayout.elements.ParagraphElement") as Class;
            this._paragraph = new this._paragraphClass();
            this._spanClass = getDefinitionByName("flashx.textLayout.elements.SpanElement") as Class;
            this._span = new this._spanClass();
            this._paragraph.addChild(this._span);
            this._textFlow.addChild(this._paragraph);
            this._containerControllerClass = getDefinitionByName("flashx.textLayout.container.ContainerController") as Class;
            this._containerController = new this._containerControllerClass(this._container,this._textField.model.width,this._textField.model.height);
            this._containerController.paddingTop = 5;
            this._containerController.paddingRight = 3;
            this._textFlow.flowComposer.addController(this._containerController);
         }
         catch(e:ReferenceError)
         {
         }
         catch(e:VerifyError)
         {
         }
      }
      
      private function drawBackground(param1:uint = 16711680, param2:Number = 1) : void
      {
         if(!this._background)
         {
            this._background = new Shape();
            this._container.addChildAt(this._background,0);
         }
         this._background.graphics.clear();
         this._background.graphics.beginFill(param1,param2);
         this._background.graphics.drawRect(0,0,this._textField.model.width,this._textField.model.height);
         this._background.graphics.endFill();
      }
      
      private function activateInputFieldBehaviour() : void
      {
         if(this._inputBehaviourInitialized)
         {
            return;
         }
         this._inputBehaviourInitialized = true;
         if(!this._textFlow.interactionManager || this._textFlow.interactionManager is this._selectionManagerClass)
         {
            this._textFlow.interactionManager = this.getEditManager();
         }
         this._textFlow.addEventListener(this._selectionEventClass.SELECTION_CHANGE,this.onSelectionChangeEvent);
         this._textFlow.addEventListener(this._flowOperationEventClass.FLOW_OPERATION_BEGIN,this.onFlowOperationBeginEvent);
         this._textFlow.addEventListener(this._flowOperationEventClass.FLOW_OPERATION_END,this.onFlowOperationEndEvent);
         this._container.addEventListener(FocusEvent.FOCUS_IN,this.onFocusInEvent);
         this._container.addEventListener(FocusEvent.FOCUS_OUT,this.onFocusOutEvent);
         this._container.addEventListener(KeyboardEvent.KEY_DOWN,this.onKeyDownEvent);
      }
      
      private function onFlowOperationBeginEvent(param1:Event) : void
      {
         var _loc2_:Object = null;
         if(this._displayAsPassword || this._restrict != null && this._restrict != "")
         {
            _loc2_ = this._flowOperationEventClass(param1).operation;
            this.handleFlowOperation(_loc2_);
         }
      }
      
      private function handleFlowOperation(param1:Object) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:String = null;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         switch(true)
         {
            case param1 is this._insertTextOperationClass:
               _loc2_ = this._insertTextOperationClass(param1);
               if(this._restrict != null && this._restrict != "")
               {
                  _loc2_.text = _loc2_.text.replace(this._restrictRegExp,"");
               }
               if(this._displayAsPassword)
               {
                  this._passwordText = this.composePasswordString(this._passwordText,_loc2_.absoluteStart,_loc2_.absoluteEnd,_loc2_.text);
                  _loc2_.text = this.replaceStringWithAsterisks(_loc2_.text);
               }
               break;
            case param1 is this._deleteTextOperationClass:
               if(this._displayAsPassword)
               {
                  _loc5_ = this._deleteTextOperationClass(param1);
                  this._passwordText = this.composePasswordString(this._passwordText,_loc5_.absoluteStart,_loc5_.absoluteEnd,"");
               }
               break;
            case param1 is this._pasteOperationClass:
               _loc3_ = this._pasteOperationClass(param1);
               _loc4_ = _loc3_.textScrap.textFlow.getText();
               _loc3_.textScrap = null;
               this._textFlow.interactionManager.insertText(_loc4_);
               break;
            case param1 is this._cutOperationClass:
               if(this._displayAsPassword)
               {
                  _loc6_ = this._cutOperationClass(param1);
                  this._passwordText = this.composePasswordString(this._passwordText,_loc6_.absoluteStart,_loc6_.absoluteEnd,"");
               }
         }
      }
      
      private function replaceStringWithAsterisks(param1:String) : String
      {
         var _loc2_:* = "";
         var _loc3_:int = 0;
         while(_loc3_ < param1.length)
         {
            _loc2_ += "*";
            _loc3_++;
         }
         return _loc2_;
      }
      
      private function composePasswordString(param1:String, param2:int, param3:int, param4:String) : String
      {
         return param1.substring(0,param2) + param4 + param1.substring(param3,param1.length);
      }
      
      private function deactivateInputFieldBehaviour() : void
      {
         if(this._textField.model.selectable)
         {
            this._textFlow.interactionManager = this.getSelectionManager();
         }
         else
         {
            this._textFlow.interactionManager = null;
         }
         this._textFlow.removeEventListener(this._selectionEventClass.SELECTION_CHANGE,this.onSelectionChangeEvent);
         this._textFlow.removeEventListener(this._flowOperationEventClass.FLOW_OPERATION_BEGIN,this.onFlowOperationBeginEvent);
         this._textFlow.removeEventListener(this._flowOperationEventClass.FLOW_OPERATION_END,this.onFlowOperationEndEvent);
         this._container.removeEventListener(FocusEvent.FOCUS_IN,this.onFocusInEvent);
         this._container.removeEventListener(FocusEvent.FOCUS_OUT,this.onFocusOutEvent);
         this._container.removeEventListener(KeyboardEvent.KEY_DOWN,this.onKeyDownEvent);
         this._container.removeEventListener(TextEvent.TEXT_INPUT,this.onTextInputEvent);
         this._inputBehaviourInitialized = false;
      }
      
      private function getSelectionManager() : Object
      {
         if(!this._selectionManager)
         {
            this._selectionManager = new this._selectionManagerClass();
         }
         return this._selectionManager;
      }
      
      private function getEditManager() : Object
      {
         if(!this._textField.model.multiline)
         {
            this._editManagerClass = getDefinitionByName("com.goodgamestudios.textfield.manager.GGSEditManager") as Class;
            this._customEditManager = new this._editManagerClass();
            return this._customEditManager;
         }
         this._editManagerClass = getDefinitionByName("flashx.textLayout.edit.EditManager") as Class;
         this._editManager = new this._editManagerClass();
         return this._editManager;
      }
      
      private function onFlowOperationEndEvent(param1:Event) : void
      {
         this._textField.model.text = (this._textField as IBasicInputGGSTextField).displayAsPassword ? this._passwordText : this._textFlow.getText();
         if(Boolean(this._textField.model.maxChars) && this._textFlow.getText().length > this._textField.model.maxChars)
         {
            (this._textFlow.interactionManager as this._iEditManagerClass).selectRange(this._textField.model.maxChars,this._textFlow.getText().length);
            (this._textFlow.interactionManager as this._iEditManagerClass).deleteText();
         }
      }
      
      private function onSelectionChangeEvent(param1:Event) : void
      {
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
      
      private function onTextInputEvent(param1:TextEvent) : void
      {
         this._textField.textInput.dispatchTyped(this._textField as IBasicGGSTextField);
      }
      
      private function onFocusOutEvent(param1:FocusEvent) : void
      {
         this._textField.focusOut.dispatchTyped(this._textField as IBasicGGSTextField);
      }
      
      private function recreateEmptyFlowContent() : void
      {
         while(this._textFlow.numChildren > 0)
         {
            this._textFlow.removeChildAt(0);
         }
         this._paragraph = new this._paragraphClass();
         this._paragraph.addChild(this._span);
         this._textFlow.addChild(this._paragraph);
      }
      
      private function onFocusInEvent(param1:FocusEvent) : void
      {
         this._textFlow.interactionManager.setFocus();
         this._textField.focusIn.dispatchTyped(this._textField as IBasicGGSTextField);
      }
      
      private function onMouseOutEvent(param1:MouseEvent) : void
      {
         this._textField.mouseOut.dispatchTyped(this._textField as IBasicGGSTextField);
      }
      
      private function onMouseOverEvent(param1:MouseEvent) : void
      {
         this._textField.mouseOver.dispatchTyped(this._textField as IBasicGGSTextField);
      }
      
      private function onClickEvent(param1:MouseEvent) : void
      {
         this._textField.click.dispatchTyped(this._textField as IBasicGGSTextField);
      }
      
      private function onFlowElementMouseEventClickEvent(param1:Event) : void
      {
         var _loc2_:String = String(((param1 as this._flowElementMouseEventClass).flowElement as this._linkElementClass).href).split(":")[1];
         this._textField.htmlLinkClick.dispatchTyped(this._textField,_loc2_);
      }
      
      private function convertDefaultTextFormatIntoTextLayoutFormat(param1:Object, param2:TextFormat) : Object
      {
         var _loc3_:Object = null;
         if(param1)
         {
            _loc3_ = param1;
         }
         else
         {
            _loc3_ = new this._textFormatFormatClass();
         }
         _loc3_.color = this._currentFontConfig.debug ? this._currentFontConfig.debugColor : param2.color;
         _loc3_.fontSize = param2.size;
         _loc3_.textAlign = _loc3_.textAlign ? _loc3_.textAlign : TLFFormatUtil.convertTextFormatAlignToTLFTextAlign(param2.align);
         _loc3_.fontLookup = "embeddedCFF";
         _loc3_.fontFamily = this._currentFontConfig.fontName;
         _loc3_.textIndent = param2.indent;
         _loc3_.renderingMode = "cff";
         return _loc3_;
      }
      
      public function displayText(param1:String, param2:AbstractTextContentVO = null) : void
      {
         if(!this._textFlow)
         {
            return;
         }
         if(param1 == "")
         {
            this.clearText();
            return;
         }
         if(Boolean(param2) && param2 is HTMLTextVO)
         {
            this.createHTMLParagraph(param1,param2 as HTMLTextVO);
         }
         else if(this._displayAsPassword)
         {
            this.span.text = this.replaceStringWithAsterisks(param1);
         }
         else
         {
            this.span.text = param1;
            if(param1 != this._textFlow.getText())
            {
               this.recreateEmptyFlowContent();
               this.span.text = param1;
            }
         }
         this.updateTextFlow();
      }
      
      private function updateTextFlow() : void
      {
         try
         {
            this._textFlow.flowComposer.updateAllControllers();
         }
         catch(e:Error)
         {
         }
      }
      
      private function clearText() : void
      {
         if(Boolean(this._textFlow.interactionManager) && this._textFlow.interactionManager is this._editManagerClass)
         {
            this._textFlow.interactionManager.selectAll();
            this._textFlow.interactionManager.deleteText();
         }
         else
         {
            this.span.text = "";
            this.updateTextFlow();
         }
      }
      
      private function get span() : Object
      {
         return this._paragraph.getChildAt(0) as this._spanClass;
      }
      
      private function createHTMLParagraph(param1:String, param2:HTMLTextVO) : void
      {
         var _loc3_:Object = null;
         var _loc4_:Object = null;
         var _loc5_:Object = null;
         var _loc6_:uint = 0;
         var _loc7_:* = null;
         var _loc8_:Object = null;
         var _loc9_:Object = null;
         if(!this._htmlTextFlowCreate || this._htmlTextFlowCreate && !param2.appendText)
         {
            this._htmlTextFlowCreate = true;
            while(this._textFlow.numChildren > 0)
            {
               this._textFlow.removeChildAt(0);
            }
            this.disposeTextFlow();
            this._textFlow = this._textConverterClass["importToFlow"](param1,this._textConverterClass.TEXT_FIELD_HTML_FORMAT);
            this._textFlow.flowComposer.addController(this._containerController);
            if(param2.linkFormats)
            {
               _loc3_ = new this._textFormatFormatClass();
               _loc3_.color = param2.linkFormats.linkHoverFormat.color;
               _loc3_.textDecoration = param2.linkFormats.linkHoverFormat.textDecoration;
               _loc4_ = new this._textFormatFormatClass();
               _loc4_.color = param2.linkFormats.linkActiveFormat.color;
               _loc4_.textDecoration = param2.linkFormats.linkActiveFormat.textDecoration;
               _loc5_ = new this._textFormatFormatClass();
               _loc5_.color = param2.linkFormats.linkNormalFormat.color;
               _loc5_.textDecoration = param2.linkFormats.linkNormalFormat.textDecoration;
               this._textFlow.linkHoverFormat = _loc3_;
               this._textFlow.linkNormalFormat = _loc5_;
               this._textFlow.linkActiveFormat = _loc4_;
            }
            this._textFlow.hostFormat = this.getTextLayoutFormat();
            this.activate();
         }
         else if(param2.appendText)
         {
            _loc6_ = uint(this._textField.model.htmlText.children().length());
            _loc7_ = "<root>" + this._textField.model.htmlText.children()[_loc6_ - 1] + "</root>";
            _loc8_ = this._textConverterClass["importToFlow"](_loc7_,this._textConverterClass.TEXT_FIELD_HTML_FORMAT);
            _loc9_ = _loc8_.getChildAt(0);
            this._textFlow.addChild(_loc9_);
            if(this._textFlow.numChildren > _loc6_)
            {
               this._textFlow.removeChildAt(0);
            }
         }
         this._textFlow.flowComposer.updateAllControllers();
      }
      
      public function applyFontConfiguration(param1:FontConfigVO) : void
      {
         if(!this._textFlow)
         {
            this.createTLFCopy();
         }
         this.currentFontConfig = param1;
         this._textField.model.textAlign = this._textField.model.textAlign != GGSTextAlign.LEFT ? this._textField.model.textAlign : GGSTextAlign.RIGHT;
         this._textFlow.flowComposer.updateAllControllers();
      }
      
      public function activate() : void
      {
         var _loc1_:String = null;
         var _loc2_:String = null;
         if(!this._textFlow)
         {
            return;
         }
         for each(_loc1_ in this._textField.model.registeredEventListeners)
         {
            this.addEventListenerForEventType(_loc1_);
         }
         _loc2_ = "rtl";
         this._textFlow.direction = _loc2_;
         this._textField.originalTextField.visible = false;
         this._container.visible = true;
      }
      
      public function deactivate() : void
      {
         var _loc1_:String = null;
         if(!this._textFlow)
         {
            return;
         }
         for each(_loc1_ in this._textField.model.registeredEventListeners)
         {
            this.removeEventListenerForEventType(_loc1_);
         }
         this._textField.originalTextField.visible = true;
         this._textField.originalTextField.mouseEnabled = true;
         this._container.visible = false;
      }
      
      private function getTextLayoutFormat() : Object
      {
         return this.convertDefaultTextFormatIntoTextLayoutFormat(this._textFlow.hostFormat,this._currentFontConfig.textFormat);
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
         if(this._textField.model.size)
         {
            this._currentFontConfig.textFormat.size = this._textField.model.size;
         }
         else
         {
            this._textField.model.size = param1.textFormat.size;
         }
         if(this._textField.model.indent)
         {
            this._currentFontConfig.textFormat.indent = this._textField.model.indent;
         }
         else
         {
            this._textField.model.indent = 0;
         }
         this._currentFontConfig = param1;
      }
      
      public function setFocus() : void
      {
         if(!this._textFlow.interactionManager)
         {
            return;
         }
         this._textFlow.interactionManager.selectAll();
         this._textFlow.interactionManager.setFocus();
      }
      
      public function updateTabIndex(param1:uint) : void
      {
         this._container.tabIndex = param1;
      }
      
      public function updateTabEnabled(param1:Boolean) : void
      {
         this._container.tabEnabled = param1;
      }
      
      public function updateMaxChars(param1:uint) : void
      {
      }
      
      public function updateX(param1:Number) : void
      {
         this._textField.originalTextField.x = param1;
         this._container.x = param1;
      }
      
      public function updateY(param1:Number) : void
      {
         this._textField.originalTextField.y = param1;
         this._container.y = param1;
      }
      
      public function updateWidth(param1:Number) : void
      {
         this._containerController.setCompositionSize(param1,this._containerController.compositionHeight);
         this._textField.originalTextField.width = param1;
         this._textFlow.flowComposer.updateAllControllers();
      }
      
      public function updateHeight(param1:Number) : void
      {
         this._containerController.setCompositionSize(this._containerController.compositionWidth,param1);
         this._textField.originalTextField.height = param1;
         this._textFlow.flowComposer.updateAllControllers();
      }
      
      public function updateScaleX(param1:Number) : void
      {
         this._container.scaleX = param1;
      }
      
      public function updateScaleY(param1:Number) : void
      {
         this._container.scaleY = param1;
      }
      
      public function updateRotation(param1:Number) : void
      {
         this._container.rotation = param1;
      }
      
      public function updateBackground(param1:Boolean) : void
      {
         if(param1)
         {
            this.drawBackground(this._textField.model.backgroundColor);
         }
         else if(this._background)
         {
            this._container.removeChild(this._background);
            this._background = null;
         }
      }
      
      public function updateBackgroundColor(param1:uint) : void
      {
         if(!this._background)
         {
            return;
         }
         this.drawBackground(param1);
      }
      
      public function updateIndent(param1:Number) : void
      {
         this._currentFontConfig.textFormat.indent = param1;
         this._textFlow.hostFormat = this.getTextLayoutFormat();
         this._textFlow.flowComposer.updateAllControllers();
      }
      
      public function dispose() : void
      {
         this.disposeTextFlow();
         this._container.removeEventListener(FocusEvent.FOCUS_IN,this.onFocusInEvent);
         this._container.removeEventListener(FocusEvent.FOCUS_OUT,this.onFocusOutEvent);
         this._container.removeEventListener(MouseEvent.CLICK,this.onClickEvent);
         this._container.removeEventListener(MouseEvent.MOUSE_OVER,this.onMouseOverEvent);
         this._container.removeEventListener(MouseEvent.MOUSE_OUT,this.onMouseOutEvent);
         this._container.removeEventListener(KeyboardEvent.KEY_DOWN,this.onKeyDownEvent);
         this._container.removeEventListener(KeyboardEvent.KEY_UP,this.onKeyUpEvent);
      }
      
      private function disposeTextFlow() : void
      {
         this._textFlow.removeEventListener(this._selectionEventClass.SELECTION_CHANGE,this.onSelectionChangeEvent);
         this._textFlow.removeEventListener(this._flowOperationEventClass.FLOW_OPERATION_BEGIN,this.onFlowOperationBeginEvent);
         this._textFlow.removeEventListener(this._flowOperationEventClass.FLOW_OPERATION_END,this.onFlowOperationEndEvent);
         this._textFlow.removeEventListener(this._flowElementMouseEventClass.CLICK,this.onFlowElementMouseEventClickEvent);
         this._textFlow.flowComposer.removeAllControllers();
         this._textFlow.interactionManager = null;
         this._textFlow.hostFormat = null;
      }
      
      public function updateDisplayAsPassword(param1:Boolean) : void
      {
         this._displayAsPassword = param1;
      }
      
      public function get containsDefaultTextContent() : Boolean
      {
         var _loc1_:String = this._textField.text;
         if(_loc1_ == this._textField.model.textDefault)
         {
            return true;
         }
         return false;
      }
      
      public function updateMultiline(param1:Boolean) : void
      {
         this._textFlow.interactionManager = this.getEditManager();
         this._textFlow.flowComposer.updateAllControllers();
      }
      
      public function updateWordwrap(param1:Boolean) : void
      {
         if(!param1)
         {
            this._textFlow.lineBreak = GGSLineBreak.EXPLICIT;
         }
         else
         {
            this._textFlow.lineBreak = GGSLineBreak.TO_FIT;
         }
         this._textFlow.flowComposer.updateAllControllers();
      }
      
      public function get textWidth() : Number
      {
         return this._containerController.getContentBounds().width;
      }
      
      public function get textHeight() : Number
      {
         return this._containerController.getContentBounds().height;
      }
      
      public function get caretIndex() : uint
      {
         return 0;
      }
      
      public function updateMouseEnabled(param1:Boolean) : void
      {
         this._container.mouseEnabled = param1;
         this._container.mouseChildren = param1;
      }
      
      public function setSelection(param1:int, param2:int) : void
      {
         var beginIndex:int = param1;
         var endIndex:int = param2;
         if(!this._textFlow.interactionManager)
         {
            this._textField.model.selectable = true;
         }
         try
         {
            this._textFlow.interactionManager.selectRange(beginIndex,endIndex);
            this._textFlow.interactionManager.setFocus();
         }
         catch(e:Error)
         {
         }
      }
      
      public function updateSelectable(param1:Boolean) : void
      {
         if(param1)
         {
            this._textFlow.interactionManager = this._textField.model.type == TextFieldType.INPUT ? this.getEditManager() : this.getSelectionManager();
         }
         else
         {
            this._textFlow.interactionManager = null;
         }
      }
      
      public function updateType(param1:String) : void
      {
         if(param1 == TextFieldType.INPUT)
         {
            this._textField.model.selectable = true;
            this.activateInputFieldBehaviour();
         }
         else if(param1 == TextFieldType.DYNAMIC)
         {
            this._textField.model.selectable = this._textField.model.selectableDefault;
            this.deactivateInputFieldBehaviour();
         }
         this._textFlow.flowComposer.updateAllControllers();
      }
      
      public function updateSize(param1:Object) : void
      {
         this._currentFontConfig.textFormat.size = param1;
         this._textFlow.hostFormat = this.getTextLayoutFormat();
         this._textFlow.flowComposer.updateAllControllers();
      }
      
      public function updateColor(param1:Object) : void
      {
         this._currentFontConfig.textFormat.color = param1;
         this._textFlow.hostFormat = this.getTextLayoutFormat();
         this._textFlow.flowComposer.updateAllControllers();
      }
      
      public function updateVerticalAlign(param1:String) : void
      {
         this._textFlow.verticalAlign = param1;
         this._textFlow.flowComposer.updateAllControllers();
      }
      
      public function updateTextAlign(param1:String) : void
      {
         var _loc2_:Object = this.getTextLayoutFormat();
         _loc2_.textAlign = param1;
         this._textFlow.hostFormat = _loc2_;
         this._textFlow.flowComposer.updateAllControllers();
      }
      
      public function addEventListenerForEventType(param1:String) : void
      {
         switch(param1)
         {
            case MouseEvent.CLICK:
               this._container.addEventListener(MouseEvent.CLICK,this.onClickEvent);
               break;
            case FocusEvent.FOCUS_IN:
               this._container.addEventListener(FocusEvent.FOCUS_IN,this.onFocusInEvent);
               break;
            case FocusEvent.FOCUS_OUT:
               this._container.addEventListener(FocusEvent.FOCUS_OUT,this.onFocusOutEvent);
               break;
            case KeyboardEvent.KEY_DOWN:
               this._container.addEventListener(KeyboardEvent.KEY_DOWN,this.onKeyDownEvent);
               break;
            case KeyboardEvent.KEY_UP:
               this._container.addEventListener(KeyboardEvent.KEY_UP,this.onKeyUpEvent);
               break;
            case MouseEvent.MOUSE_OVER:
               this._container.addEventListener(MouseEvent.MOUSE_OVER,this.onMouseOverEvent);
               break;
            case MouseEvent.MOUSE_OUT:
               this._container.addEventListener(MouseEvent.MOUSE_OUT,this.onMouseOutEvent);
               break;
            case HTMLLinkClickSignal.HTML_LINK_CLICK:
               this._textFlow.addEventListener(this._flowElementMouseEventClass.CLICK,this.onFlowElementMouseEventClickEvent);
               break;
            case TextEvent.TEXT_INPUT:
               this._textFlow.addEventListener(TextEvent.TEXT_INPUT,this.onTextInputEvent);
         }
      }
      
      public function removeEventListenerForEventType(param1:String) : void
      {
         switch(param1)
         {
            case MouseEvent.CLICK:
               this._container.removeEventListener(MouseEvent.CLICK,this.onClickEvent);
               break;
            case FocusEvent.FOCUS_IN:
               this._container.removeEventListener(FocusEvent.FOCUS_IN,this.onFocusInEvent);
               break;
            case FocusEvent.FOCUS_OUT:
               this._container.removeEventListener(FocusEvent.FOCUS_OUT,this.onFocusOutEvent);
               break;
            case KeyboardEvent.KEY_DOWN:
               this._container.removeEventListener(KeyboardEvent.KEY_DOWN,this.onKeyDownEvent);
               break;
            case KeyboardEvent.KEY_UP:
               this._container.removeEventListener(KeyboardEvent.KEY_UP,this.onKeyUpEvent);
               break;
            case MouseEvent.MOUSE_OVER:
               this._container.removeEventListener(MouseEvent.MOUSE_OVER,this.onMouseOverEvent);
               break;
            case MouseEvent.MOUSE_OUT:
               this._container.removeEventListener(MouseEvent.MOUSE_OUT,this.onMouseOutEvent);
               break;
            case HTMLLinkClickSignal.HTML_LINK_CLICK:
               this._textFlow.removeEventListener(this._flowElementMouseEventClass.CLICK,this.onFlowElementMouseEventClickEvent);
               break;
            case TextEvent.TEXT_INPUT:
               this._textFlow.removeEventListener(TextEvent.TEXT_INPUT,this.onTextInputEvent);
         }
      }
      
      public function hasEventListenerForEventType(param1:String) : Boolean
      {
         return this._container.hasEventListener(param1);
      }
      
      public function updateVisible(param1:Boolean) : void
      {
         this._container.visible = param1;
      }
      
      public function updateRestrict(param1:String) : void
      {
         this._restrict = param1;
         if(this._restrict != null && this._restrict != "")
         {
            this._restrictRegExp = new RegExp("[^" + this._restrict + "]","g");
            this._textField.model.text = this._textField.model.text.replace(this._restrictRegExp,"");
         }
         else
         {
            this._restrictRegExp = null;
         }
         this._textFlow.flowComposer.updateAllControllers();
      }
      
      public function set autoSize(param1:String) : void
      {
         switch(param1)
         {
            case TextFieldAutoSize.CENTER:
               if(this.textWidth > this._container.width)
               {
                  this.updateWidth(this.textWidth);
               }
               if(this.textHeight > this._container.height)
               {
                  this.updateHeight(this.textHeight);
               }
         }
      }
   }
}

