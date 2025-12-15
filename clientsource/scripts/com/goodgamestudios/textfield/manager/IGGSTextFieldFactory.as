package com.goodgamestudios.textfield.manager
{
   import com.goodgamestudios.textfield.textfield.IInternalGGSTextField;
   import flash.text.TextField;
   
   public interface IGGSTextFieldFactory
   {
      
      function createAdvancedTextField(param1:TextField) : IInternalGGSTextField;
   }
}

