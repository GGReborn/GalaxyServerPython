package
{
   public class BasicStateModifiableButton extends BasicStateButton
   {
      
      private var _modifiedState:Boolean;
      
      public function BasicStateModifiableButton()
      {
         super();
         _state = STATE_UP;
      }
      
      override protected function setState(param1:int) : void
      {
         super.setState(param1);
         if(this._modifiedState)
         {
            myBackground.gotoAndStop(2);
         }
         else
         {
            myBackground.gotoAndStop(1);
         }
      }
      
      public function get modifiedState() : Boolean
      {
         return this._modifiedState;
      }
      
      public function set modifiedState(param1:Boolean) : void
      {
         this._modifiedState = param1;
         this.setState(_state);
      }
   }
}

