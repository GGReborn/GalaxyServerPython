package
{
   public class BasicStateTextFieldButton extends BasicStateButton
   {
      
      public function BasicStateTextFieldButton()
      {
         super();
      }
      
      override protected function updateTextfieldSize() : void
      {
         if(textField)
         {
            textField.width = textField.textWidth + 4;
         }
      }
      
      override protected function updateTextfieldPosition() : void
      {
         if(textField)
         {
            textField.x = -(textField.width * 0.5) + textXOffset;
         }
      }
      
      override protected function updateBackground() : void
      {
         var _loc1_:Number = 0;
         if(textField)
         {
            _loc1_ = textField.width;
         }
         if(myBackground)
         {
            this.updateBackgroundSize(_loc1_);
            this.updateBackgroundPosition();
         }
      }
      
      protected function updateBackgroundSize(param1:Number) : void
      {
         if(myBackground)
         {
            myBackground.width = Math.max(_minWidth,param1 + textXOffset + 20);
         }
      }
      
      protected function updateBackgroundPosition() : void
      {
         if(myBackground)
         {
            myBackground.x = -(myBackground.width * 0.5);
         }
      }
   }
}

