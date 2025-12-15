package
{
   [Embed(source="/_assets/assets.swf", symbol="symbol1066")]
   public dynamic class Btn_DistanceWeapons_Tab extends BasicStateButton
   {
      
      public function Btn_DistanceWeapons_Tab()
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

