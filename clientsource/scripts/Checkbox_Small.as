package
{
   [Embed(source="/_assets/assets.swf", symbol="symbol1345")]
   public dynamic class Checkbox_Small extends CheckBoxButton
   {
      
      public function Checkbox_Small()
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

