package
{
   [Embed(source="/_assets/assets.swf", symbol="symbol2766")]
   public dynamic class QuestPanel_Btn_Daily extends BasicStateModifiableButton
   {
      
      public function QuestPanel_Btn_Daily()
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

