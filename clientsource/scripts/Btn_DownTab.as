package
{
   [Embed(source="/_assets/assets.swf", symbol="symbol3128")]
   public dynamic class Btn_DownTab extends BasicStateButton
   {
      
      public function Btn_DownTab()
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

