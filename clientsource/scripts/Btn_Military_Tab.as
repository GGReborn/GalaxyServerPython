package
{
   [Embed(source="/_assets/assets.swf", symbol="symbol2657")]
   public dynamic class Btn_Military_Tab extends BasicStateButton
   {
      
      public function Btn_Military_Tab()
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

