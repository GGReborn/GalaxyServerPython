package
{
   public class BasicStateTextFieldLeftGrowButton extends BasicStateTextFieldButton
   {
      
      public function BasicStateTextFieldLeftGrowButton()
      {
         super();
      }
      
      override protected function updateTextfieldPosition() : void
      {
         if(textField)
         {
            textField.x = -textField.width;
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
            myBackground.x = -(myBackground.width - 10);
         }
      }
   }
}

