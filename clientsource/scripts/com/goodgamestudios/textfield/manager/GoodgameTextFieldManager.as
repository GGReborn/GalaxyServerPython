package com.goodgamestudios.textfield.manager
{
   import com.goodgamestudios.language.countryMapper.GGSCountryController;
   import com.goodgamestudios.language.fontManager.ILanguageFontManager;
   import com.goodgamestudios.textfield.manager.vo.InternalGGSTextFieldConfigVO;
   import com.goodgamestudios.textfield.textfield.IBasicGGSTextField;
   import com.goodgamestudios.textfield.textfield.IInternalGGSTextField;
   import com.goodgamestudios.textfield.textfield.ITextComposer;
   import com.goodgamestudios.textfield.textfield.behaviour.IGGSTextFieldBehaviour;
   import com.goodgamestudios.textfield.textfield.composer.BasicTextComposer;
   import com.goodgamestudios.textfield.textfield.vo.AbstractTextContentVO;
   import com.goodgamestudios.textfield.textfield.vo.LocalizationVO;
   import com.goodgamestudios.textfield.textfield.vo.LocalizedNumberVO;
   import com.goodgamestudios.textfield.textfield.vo.NumberVO;
   import com.goodgamestudios.textfield.textfield.vo.TextVO;
   import com.goodgamestudios.utils.DictionaryUtil;
   import flash.events.Event;
   import flash.text.TextField;
   import flash.text.TextFieldType;
   import flash.utils.Dictionary;
   
   public class GoodgameTextFieldManager implements ITextFieldManager
   {
      
      private static var textFieldManager:ITextFieldManager;
      
      public static const NAME:String = "GoodgameTextFieldManager";
      
      private var _textFieldFactory:IGGSTextFieldFactory;
      
      private var _languageData:ILanguageData;
      
      private var _textFieldList:Dictionary;
      
      private var _fontManager:ILanguageFontManager;
      
      private var _textComposer:ITextComposer;
      
      private var _mouseOutBehaviour:IGGSTextFieldBehaviour;
      
      private var _mouseOverBehaviour:IGGSTextFieldBehaviour;
      
      private var _maxRegisteredTextFields:int;
      
      public function GoodgameTextFieldManager()
      {
         super();
         this.init();
         if(textFieldManager)
         {
            throw new Error(NAME + " Calling constructor not allowed! Use getInstance instead.");
         }
      }
      
      public static function getInstance() : ITextFieldManager
      {
         if(!textFieldManager)
         {
            textFieldManager = new GoodgameTextFieldManager();
         }
         return textFieldManager as ITextFieldManager;
      }
      
      private function init() : void
      {
         this.resetTextFieldList();
         this._maxRegisteredTextFields = 0;
         this._textComposer = new BasicTextComposer();
      }
      
      private function resetTextFieldList() : void
      {
         this._textFieldList = new Dictionary();
         this._maxRegisteredTextFields = 0;
      }
      
      public function get countryController() : GGSCountryController
      {
         return GGSCountryController.instance;
      }
      
      public function get textFieldFactory() : IGGSTextFieldFactory
      {
         if(!this._textFieldFactory)
         {
            this._textFieldFactory = new GoodgameAdvancedTextFieldFactory();
         }
         return this._textFieldFactory;
      }
      
      public function set textFieldFactory(param1:IGGSTextFieldFactory) : void
      {
         this._textFieldFactory = param1;
      }
      
      public function isTextFieldRegistered(param1:TextField) : Boolean
      {
         return DictionaryUtil.containsKey(this._textFieldList,param1);
      }
      
      public function getTextField(param1:TextField) : IBasicGGSTextField
      {
         return this.getInternalTextField(param1) as IBasicGGSTextField;
      }
      
      private function getInternalTextField(param1:TextField) : IInternalGGSTextField
      {
         var _loc2_:IInternalGGSTextField = null;
         if(!param1)
         {
            return null;
         }
         if(DictionaryUtil.containsKey(this._textFieldList,param1))
         {
            _loc2_ = this._textFieldList[param1] as IInternalGGSTextField;
         }
         else
         {
            _loc2_ = this.referenceTextField(param1);
         }
         return _loc2_;
      }
      
      private function referenceTextField(param1:TextField) : IInternalGGSTextField
      {
         var _loc2_:IInternalGGSTextField = this.textFieldFactory.createAdvancedTextField(param1);
         _loc2_.textComposer = this._textComposer;
         _loc2_.fontManager = this._fontManager;
         this._textFieldList[param1] = _loc2_;
         return _loc2_;
      }
      
      private function onMouseOut(param1:IBasicGGSTextField) : void
      {
         this._mouseOutBehaviour.execute();
      }
      
      private function onMouseOver(param1:IBasicGGSTextField) : void
      {
         this._mouseOverBehaviour.execute();
      }
      
      public function unregisterTextField(param1:TextField) : Boolean
      {
         var _loc2_:IInternalGGSTextField = null;
         if(DictionaryUtil.containsKey(this._textFieldList,param1))
         {
            _loc2_ = this._textFieldList[param1] as IInternalGGSTextField;
            delete this._textFieldList[param1];
            _loc2_.unregister();
            return true;
         }
         return false;
      }
      
      public function unregisterTextFieldByReference(param1:IBasicGGSTextField) : Boolean
      {
         var _loc2_:IInternalGGSTextField = null;
         var _loc3_:Object = null;
         if(DictionaryUtil.containsValue(this._textFieldList,param1))
         {
            _loc3_ = DictionaryUtil.getKeyForValue(this._textFieldList,param1);
            _loc2_ = this._textFieldList[_loc3_] as IInternalGGSTextField;
            delete this._textFieldList[_loc3_];
            _loc2_.unregister();
            return true;
         }
         return false;
      }
      
      public function get registeredTextFieldAmount() : uint
      {
         var _loc1_:uint = 0;
         var _loc2_:IInternalGGSTextField = null;
         for each(_loc2_ in this._textFieldList)
         {
            _loc1_++;
         }
         return _loc1_;
      }
      
      public function unregisterAllTextFields() : void
      {
         var _loc1_:IInternalGGSTextField = null;
         for each(_loc1_ in this._textFieldList)
         {
            delete this._textFieldList[_loc1_.originalTextField];
            _loc1_.unregister();
            _loc1_ = null;
         }
         this.resetTextFieldList();
      }
      
      public function saveAndSetText(param1:TextField, param2:String, param3:Object = null, param4:Boolean = true) : void
      {
         if(!param1)
         {
            return;
         }
         if(param2 == null)
         {
            return;
         }
         var _loc5_:IInternalGGSTextField = this.getInternalTextField(param1);
         this.updateText(_loc5_,new LocalizationVO(param2,param3,param4));
      }
      
      public function setText(param1:TextField, param2:String, param3:Boolean = true) : void
      {
         if(!param1)
         {
            return;
         }
         if(param2 == null)
         {
            param2 = "";
         }
         var _loc4_:IInternalGGSTextField = this.getInternalTextField(param1);
         if(param2 == "")
         {
            _loc4_.textContentVO = new TextVO(param2);
            return;
         }
         var _loc5_:Number = Number(param2);
         var _loc6_:* = !isNaN(_loc5_);
         if((_loc6_) && param3)
         {
            _loc4_.textContentVO = new LocalizedNumberVO(_loc5_);
         }
         else if(_loc6_ && !param3)
         {
            _loc4_.textContentVO = new NumberVO(_loc5_);
         }
         else
         {
            _loc4_.textContentVO = new TextVO(param2);
         }
      }
      
      private function updateText(param1:IInternalGGSTextField, param2:AbstractTextContentVO) : void
      {
         if(!this._languageData || !this._languageData.languageXMLLoaded)
         {
            param2.triggerUpdate = false;
            param1.textContentVO = param2;
            param1.clearText();
            return;
         }
         param2.triggerUpdate = true;
         if(param1.type == TextFieldType.INPUT)
         {
            param1.mouseOver.add(this.onMouseOver);
            param1.mouseOut.add(this.onMouseOut);
         }
         param1.displayLocalizedText(GGSCountryController.instance.currentCountry.ggsLanguageCode,param2);
      }
      
      public function registerInputTextField(param1:TextField, param2:String, param3:Object = null, param4:Boolean = true) : IBasicGGSTextField
      {
         return this.saveAndSetText(param1,param2,param3,param4) as IBasicGGSTextField;
      }
      
      public function registerTextField(param1:TextField, param2:AbstractTextContentVO, param3:InternalGGSTextFieldConfigVO = null) : IBasicGGSTextField
      {
         if(!param1)
         {
            return null;
         }
         if(param2 === null)
         {
            return null;
         }
         if(param3)
         {
            this.applyInternalGGSTextFieldConfiguration(param3,param1);
         }
         var _loc4_:IInternalGGSTextField = this.getInternalTextField(param1);
         this.updateText(_loc4_,param2);
         return _loc4_;
      }
      
      private function applyInternalGGSTextFieldConfiguration(param1:InternalGGSTextFieldConfigVO, param2:TextField) : void
      {
         if(param1.unRegisterAutomaticallyOnRemovedFromStage)
         {
            param2.addEventListener(Event.REMOVED_FROM_STAGE,this.onOriginalTextFieldRemoved);
         }
      }
      
      private function onOriginalTextFieldRemoved(param1:Event) : void
      {
         TextField(param1.target).removeEventListener(Event.REMOVED_FROM_STAGE,this.onOriginalTextFieldRemoved);
         this.unregisterTextField(param1.target as TextField);
      }
      
      public function updateTextInAllTextFields() : void
      {
         var _loc1_:IInternalGGSTextField = null;
         for each(_loc1_ in this._textFieldList)
         {
            if(_loc1_.textContentVO)
            {
               _loc1_.textContentVO.triggerUpdate = true;
            }
            this.updateText(_loc1_,_loc1_.textContentVO);
         }
      }
      
      public function dispose() : void
      {
      }
      
      public function set fontManager(param1:ILanguageFontManager) : void
      {
         this._fontManager = param1;
      }
      
      public function get fontManager() : ILanguageFontManager
      {
         return this._fontManager;
      }
      
      public function set textComposer(param1:ITextComposer) : void
      {
         this._textComposer = param1;
      }
      
      public function get textComposer() : ITextComposer
      {
         return this._textComposer;
      }
      
      public function set mouseOutBehaviour(param1:IGGSTextFieldBehaviour) : void
      {
         this._mouseOutBehaviour = param1;
      }
      
      public function set mouseOverBehaviour(param1:IGGSTextFieldBehaviour) : void
      {
         this._mouseOverBehaviour = param1;
      }
      
      public function set languageData(param1:ILanguageData) : void
      {
         this._languageData = param1;
      }
   }
}

