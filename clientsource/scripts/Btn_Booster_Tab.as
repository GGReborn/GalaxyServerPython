package
{
   [Embed(source="/_assets/assets.swf", symbol="symbol2666")]
   public dynamic class Btn_Booster_Tab extends BasicStateButton
   {
      
      public function Btn_Booster_Tab()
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

