package
{
   [Embed(source="/_assets/assets.swf", symbol="symbol1587")]
   public dynamic class Btn_Tab_Bash extends BasicStateButton
   {
      
      public function Btn_Tab_Bash()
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

