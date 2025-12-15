package
{
   [Embed(source="/_assets/assets.swf", symbol="symbol2663")]
   public dynamic class Btn_Resource_Tab extends BasicStateButton
   {
      
      public function Btn_Resource_Tab()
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

