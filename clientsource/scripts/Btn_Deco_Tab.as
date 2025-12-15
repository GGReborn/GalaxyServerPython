package
{
   [Embed(source="/_assets/assets.swf", symbol="symbol2731")]
   public dynamic class Btn_Deco_Tab extends BasicStateButton
   {
      
      public function Btn_Deco_Tab()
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

