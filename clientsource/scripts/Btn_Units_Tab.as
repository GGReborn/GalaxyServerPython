package
{
   [Embed(source="/_assets/assets.swf", symbol="symbol1063")]
   public dynamic class Btn_Units_Tab extends BasicStateButton
   {
      
      public function Btn_Units_Tab()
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

