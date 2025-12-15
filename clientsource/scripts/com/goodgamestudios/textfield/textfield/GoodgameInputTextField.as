package com.goodgamestudios.textfield.textfield
{
   import com.goodgamestudios.stringhelper.TextValide;
   import com.goodgamestudios.textfield.textfield.html.HTMLTextVO;
   import com.goodgamestudios.textfield.textfield.vo.AbstractTextContentVO;
   import com.goodgamestudios.textfield.textfield.vo.LocalizationVO;
   import flash.text.TextField;
   
   public class GoodgameInputTextField extends GoodgameTextField implements IBasicInputGGSTextField
   {
      
      public static const NAME:String = "GoodgameInputTextField";
      
      private var _textContentDefaultVO:AbstractTextContentVO;
      
      private var _displayAsPassword:Boolean;
      
      public function GoodgameInputTextField(param1:TextField)
      {
         super(param1);
         this.updateStrategyListeners();
         selectable = true;
      }
      
      override protected function updateStrategyListeners() : void
      {
         focusOut.add(this.restoreDefaultTextContentForEmptyTextFields);
         focusIn.add(this.removeDefaultTextContent);
      }
      
      private function removeDefaultTextContent(param1:IBasicGGSTextField) : void
      {
         var _loc2_:String = _model.text;
         if(this.displayAsPassword)
         {
            _loc2_ = TextValide.trimPassword(_loc2_);
         }
         if(_loc2_ == _model.textDefault)
         {
            text = "";
         }
      }
      
      private function restoreDefaultTextContentForEmptyTextFields(param1:IBasicGGSTextField) : void
      {
         var _loc2_:String = null;
         if(this._textContentDefaultVO)
         {
            _loc2_ = text;
            if(this.displayAsPassword)
            {
               _loc2_ = TextValide.trimPassword(_loc2_);
            }
            if(_loc2_ == "")
            {
               text = _textComposer.retrieveLocalizedText(this._textContentDefaultVO as LocalizationVO);
            }
         }
      }
      
      override public function displayText() : void
      {
         if(_textContentVO is HTMLTextVO)
         {
            return;
         }
         var _loc1_:String = _model.text;
         if(!isNaN(_model.maxChars) && _model.maxChars > 0 && !this.containsDefaultTextContent)
         {
            _loc1_ = _model.text.slice(0,_model.maxChars);
         }
         if(_loc1_ === null)
         {
            _loc1_ = "";
         }
         if(this._textContentDefaultVO is LocalizationVO)
         {
            _model.textDefault = _textComposer.retrieveLocalizedText(this._textContentDefaultVO as LocalizationVO);
         }
         if(this._displayAsPassword)
         {
            if(text != _model.textDefault || _model.textDefault == "")
            {
               _model.displayAsPassword = true;
            }
            else
            {
               _model.displayAsPassword = false;
            }
         }
         _textStrategy.displayText(_loc1_);
      }
      
      public function get textContentDefaultVO() : AbstractTextContentVO
      {
         return this._textContentDefaultVO;
      }
      
      public function set textContentDefaultVO(param1:AbstractTextContentVO) : void
      {
         this._textContentDefaultVO = param1;
         _model.textDefault = _textComposer.retrieveLocalizedText(this._textContentDefaultVO as LocalizationVO);
      }
      
      public function get containsDefaultTextContent() : Boolean
      {
         return _textStrategy.containsDefaultTextContent;
      }
      
      public function get displayAsPassword() : Boolean
      {
         return this._displayAsPassword;
      }
      
      public function set displayAsPassword(param1:Boolean) : void
      {
         this._displayAsPassword = param1;
      }
   }
}

