package
{
   [Embed(source="/_assets/assets.swf", symbol="symbol2900")]
   public dynamic class Btn_OuterSpace_GalaxyMap_Tab extends BasicStateButton
   {
      
      public function Btn_OuterSpace_GalaxyMap_Tab()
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

