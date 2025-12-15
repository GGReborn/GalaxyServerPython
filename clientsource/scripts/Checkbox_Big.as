package
{
   [Embed(source="/_assets/assets.swf", symbol="symbol1752")]
   public dynamic class Checkbox_Big extends CheckBoxButton
   {
      
      public function Checkbox_Big()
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

