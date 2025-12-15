package com.goodgamestudios.textfield.textfield
{
   import com.goodgamestudios.textfield.textfield.vo.AbstractTextContentVO;
   
   public interface IBasicInputGGSTextField extends IBasicGGSTextField
   {
      
      function get textContentDefaultVO() : AbstractTextContentVO;
      
      function set textContentDefaultVO(param1:AbstractTextContentVO) : void;
      
      function get containsDefaultTextContent() : Boolean;
      
      function set displayAsPassword(param1:Boolean) : void;
      
      function get displayAsPassword() : Boolean;
   }
}

