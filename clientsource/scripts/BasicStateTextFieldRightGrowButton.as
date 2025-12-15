package
{
   public class BasicStateTextFieldRightGrowButton extends BasicStateTextFieldButton
   {
      
      public function BasicStateTextFieldRightGrowButton()
      {
         super();
      }
      
      override protected function updateTextfieldPosition() : void
      {
         if(textField)
         {
            textField.x = 0;
         }
      }
      
      override protected function updateBackgroundSize(param1:Number) : void
      {
         if(myBackground)
         {
            myBackground.width = param1 + 20;
         }
      }
      
      override protected function updateBackgroundPosition() : void
      {
         if(myBackground)
         {
            myBackground.x = -10;
         }
      }
   }
}

