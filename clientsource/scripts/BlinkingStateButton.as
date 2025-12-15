package
{
   public class BlinkingStateButton extends BasicStateButton
   {
      
      public function BlinkingStateButton()
      {
         super();
         _state = STATE_UP;
      }
      
      override protected function setState(param1:int) : void
      {
         var _loc2_:int = _state;
         super.setState(param1);
         if(_loc2_ != STATE_UP && _state == STATE_UP)
         {
            myBackground.mc_blinkingAnimation.visible = false;
         }
      }
      
      public function playBlinkAnimation() : void
      {
         if(_state == STATE_UP)
         {
            myBackground.mc_blinkingAnimation.visible = true;
            myBackground.mc_blinkingAnimation.gotoAndPlay(1);
         }
      }
   }
}

