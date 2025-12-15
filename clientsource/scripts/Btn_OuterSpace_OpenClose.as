package
{
   [Embed(source="/_assets/assets.swf", symbol="symbol2814")]
   public dynamic class Btn_OuterSpace_OpenClose extends BasicStateButton
   {
      
      public function Btn_OuterSpace_OpenClose()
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

