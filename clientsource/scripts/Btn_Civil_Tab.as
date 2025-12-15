package
{
   [Embed(source="/_assets/assets.swf", symbol="symbol2734")]
   public dynamic class Btn_Civil_Tab extends BasicStateButton
   {
      
      public function Btn_Civil_Tab()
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

