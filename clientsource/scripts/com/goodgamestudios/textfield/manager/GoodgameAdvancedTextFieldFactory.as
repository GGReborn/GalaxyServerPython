package com.goodgamestudios.textfield.manager
{
   import com.goodgamestudios.textfield.textfield.GoodgameInputTextField;
   import com.goodgamestudios.textfield.textfield.GoodgameTextField;
   import com.goodgamestudios.textfield.textfield.IInternalGGSTextField;
   import flash.text.TextField;
   import flash.text.TextFieldType;
   
   public class GoodgameAdvancedTextFieldFactory implements IGGSTextFieldFactory
   {
      
      public function GoodgameAdvancedTextFieldFactory()
      {
         super();
      }
      
      public function createAdvancedTextField(param1:TextField) : IInternalGGSTextField
      {
         if(param1.type == TextFieldType.INPUT)
         {
            return new GoodgameInputTextField(param1);
         }
         return new GoodgameTextField(param1);
      }
   }
}

