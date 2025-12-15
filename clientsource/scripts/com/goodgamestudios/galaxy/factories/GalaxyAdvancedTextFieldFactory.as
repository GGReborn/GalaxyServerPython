package com.goodgamestudios.galaxy.factories
{
   import com.goodgamestudios.galaxy.view.helper.BasicButtonTextField;
   import com.goodgamestudios.textfield.manager.GoodgameAdvancedTextFieldFactory;
   import com.goodgamestudios.textfield.textfield.IInternalGGSTextField;
   import flash.text.TextField;
   
   public class GalaxyAdvancedTextFieldFactory extends GoodgameAdvancedTextFieldFactory
   {
      
      public function GalaxyAdvancedTextFieldFactory()
      {
         super();
      }
      
      override public function createAdvancedTextField(param1:TextField) : IInternalGGSTextField
      {
         if(param1.parent is BasicButton)
         {
            return new BasicButtonTextField(param1.parent as BasicButton);
         }
         if(param1.parent is BasicRadioLabelButton)
         {
            return new BasicButtonTextField(param1.parent as BasicRadioLabelButton);
         }
         return super.createAdvancedTextField(param1);
      }
   }
}

