package
{
   [Embed(source="/_assets/assets.swf", symbol="symbol1520")]
   public dynamic class Btn_CombatLog_Reward extends BasicStateButton
   {
      
      public function Btn_CombatLog_Reward()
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

