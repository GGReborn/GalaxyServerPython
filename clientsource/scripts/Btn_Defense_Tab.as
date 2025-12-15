package
{
   [Embed(source="/_assets/assets.swf", symbol="symbol2660")]
   public dynamic class Btn_Defense_Tab extends BasicStateButton
   {
      
      public function Btn_Defense_Tab()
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

