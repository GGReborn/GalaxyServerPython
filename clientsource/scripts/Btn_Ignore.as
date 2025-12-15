package
{
   [Embed(source="/_assets/assets.swf", symbol="symbol1396")]
   public dynamic class Btn_Ignore extends BasicButton
   {
      
      public function Btn_Ignore()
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

