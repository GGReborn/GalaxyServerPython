package com.goodgamestudios.textfield.textfield
{
   import com.goodgamestudios.textfield.textfield.vo.LocalizationVO;
   import com.goodgamestudios.textfield.textfield.vo.LocalizedNumberVO;
   
   public interface ITextComposer
   {
      
      function set textByIdMethod(param1:Function) : void;
      
      function get textByIdMethod() : Function;
      
      function setNumberFormatter(param1:String) : void;
      
      function retrieveLocalizedText(param1:LocalizationVO) : String;
      
      function retrieveLocalizedNumber(param1:LocalizedNumberVO) : String;
      
      function parseGGSLinksToFlashHTMLTextLinks(param1:String) : String;
      
      function localizeNumber(param1:Number, param2:Boolean, param3:Boolean = false) : String;
      
      function parseBBCodeToFlashHTMLCode(param1:String) : String;
   }
}

