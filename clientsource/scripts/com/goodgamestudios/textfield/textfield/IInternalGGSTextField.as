package com.goodgamestudios.textfield.textfield
{
   import com.goodgamestudios.language.fontManager.ILanguageFontManager;
   import com.goodgamestudios.textfield.FontConfigVO;
   import com.goodgamestudios.textfield.textfield.vo.AbstractTextContentVO;
   import flash.text.TextField;
   
   public interface IInternalGGSTextField extends IBasicGGSTextField
   {
      
      function get uid() : Number;
      
      function unregister() : void;
      
      function set fontManager(param1:ILanguageFontManager) : void;
      
      function set textComposer(param1:ITextComposer) : void;
      
      function get textComposer() : ITextComposer;
      
      function displayLocalizedText(param1:String, param2:AbstractTextContentVO = null) : void;
      
      function updateProperties(param1:Boolean = false) : void;
      
      function get originalTextField() : TextField;
      
      function applyFontConfiguration(param1:FontConfigVO) : void;
      
      function get originalFontConfig() : FontConfigVO;
      
      function get loadedFontConfig() : FontConfigVO;
      
      function set loadedFontConfig(param1:FontConfigVO) : void;
      
      function get currentFontConfig() : FontConfigVO;
      
      function useDefaultStrategy() : void;
      
      function useTLFStrategy() : void;
      
      function get textStrategy() : ITextFieldStrategy;
      
      function get model() : GGSTextFieldModel;
   }
}

