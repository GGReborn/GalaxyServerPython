package com.goodgamestudios.textfield.manager
{
   import com.goodgamestudios.language.fontManager.ILanguageFontManager;
   import com.goodgamestudios.textfield.manager.vo.InternalGGSTextFieldConfigVO;
   import com.goodgamestudios.textfield.textfield.IBasicGGSTextField;
   import com.goodgamestudios.textfield.textfield.ITextComposer;
   import com.goodgamestudios.textfield.textfield.behaviour.IGGSTextFieldBehaviour;
   import com.goodgamestudios.textfield.textfield.vo.AbstractTextContentVO;
   import flash.text.TextField;
   
   public interface ITextFieldManager
   {
      
      function registerTextField(param1:TextField, param2:AbstractTextContentVO, param3:InternalGGSTextFieldConfigVO = null) : IBasicGGSTextField;
      
      function getTextField(param1:TextField) : IBasicGGSTextField;
      
      function isTextFieldRegistered(param1:TextField) : Boolean;
      
      function dispose() : void;
      
      function unregisterTextField(param1:TextField) : Boolean;
      
      function unregisterTextFieldByReference(param1:IBasicGGSTextField) : Boolean;
      
      function unregisterAllTextFields() : void;
      
      function set fontManager(param1:ILanguageFontManager) : void;
      
      function get fontManager() : ILanguageFontManager;
      
      function get registeredTextFieldAmount() : uint;
      
      function set textComposer(param1:ITextComposer) : void;
      
      function setText(param1:TextField, param2:String, param3:Boolean = true) : void;
      
      function saveAndSetText(param1:TextField, param2:String, param3:Object = null, param4:Boolean = true) : void;
      
      function updateTextInAllTextFields() : void;
      
      function set mouseOutBehaviour(param1:IGGSTextFieldBehaviour) : void;
      
      function set mouseOverBehaviour(param1:IGGSTextFieldBehaviour) : void;
      
      function get textFieldFactory() : IGGSTextFieldFactory;
      
      function set textFieldFactory(param1:IGGSTextFieldFactory) : void;
      
      function set languageData(param1:ILanguageData) : void;
      
      function get textComposer() : ITextComposer;
   }
}

