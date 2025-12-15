package
{
   [Embed(source="/_assets/assets.swf", symbol="symbol1348")]
   public dynamic class Btn_WriteMessage_Big extends BasicButton
   {
      
      public function Btn_WriteMessage_Big()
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

