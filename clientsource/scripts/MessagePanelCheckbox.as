package
{
   [Embed(source="/_assets/assets.swf", symbol="symbol1360")]
   public dynamic class MessagePanelCheckbox extends CheckBoxButton
   {
      
      public function MessagePanelCheckbox()
      {
         super();
         addFrameScript(0,this.frame1);
      }
      
      internal function frame1() : *
      {
         stop();
      }
   }
}

