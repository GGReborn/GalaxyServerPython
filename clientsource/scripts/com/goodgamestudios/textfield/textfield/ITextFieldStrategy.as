package com.goodgamestudios.textfield.textfield
{
   import com.goodgamestudios.textfield.FontConfigVO;
   import com.goodgamestudios.textfield.textfield.vo.AbstractTextContentVO;
   
   public interface ITextFieldStrategy
   {
      
      function activate() : void;
      
      function deactivate() : void;
      
      function dispose() : void;
      
      function displayText(param1:String, param2:AbstractTextContentVO = null) : void;
      
      function get currentFontConfig() : FontConfigVO;
      
      function set currentFontConfig(param1:FontConfigVO) : void;
      
      function applyFontConfiguration(param1:FontConfigVO) : void;
      
      function addEventListenerForEventType(param1:String) : void;
      
      function removeEventListenerForEventType(param1:String) : void;
      
      function hasEventListenerForEventType(param1:String) : Boolean;
      
      function updateX(param1:Number) : void;
      
      function updateY(param1:Number) : void;
      
      function updateWidth(param1:Number) : void;
      
      function updateHeight(param1:Number) : void;
      
      function get textWidth() : Number;
      
      function get textHeight() : Number;
      
      function updateVisible(param1:Boolean) : void;
      
      function updateScaleX(param1:Number) : void;
      
      function updateScaleY(param1:Number) : void;
      
      function updateRotation(param1:Number) : void;
      
      function updateBackground(param1:Boolean) : void;
      
      function updateBackgroundColor(param1:uint) : void;
      
      function updateMultiline(param1:Boolean) : void;
      
      function updateRestrict(param1:String) : void;
      
      function updateWordwrap(param1:Boolean) : void;
      
      function get containsDefaultTextContent() : Boolean;
      
      function updateDisplayAsPassword(param1:Boolean) : void;
      
      function setFocus() : void;
      
      function updateTabIndex(param1:uint) : void;
      
      function updateTabEnabled(param1:Boolean) : void;
      
      function updateMaxChars(param1:uint) : void;
      
      function setSelection(param1:int, param2:int) : void;
      
      function updateSelectable(param1:Boolean) : void;
      
      function updateType(param1:String) : void;
      
      function updateMouseEnabled(param1:Boolean) : void;
      
      function updateColor(param1:Object) : void;
      
      function updateSize(param1:Object) : void;
      
      function updateIndent(param1:Number) : void;
      
      function set autoSize(param1:String) : void;
      
      function updateVerticalAlign(param1:String) : void;
      
      function updateTextAlign(param1:String) : void;
      
      function get caretIndex() : uint;
   }
}

