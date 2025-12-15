package
{
   [Embed(source="/_assets/assets.swf", symbol="symbol1522")]
   public dynamic class Btn_CombatLog_Statistics extends BasicStateButton
   {
      
      public function Btn_CombatLog_Statistics()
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

