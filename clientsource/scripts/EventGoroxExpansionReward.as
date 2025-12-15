package
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol3547")]
   public dynamic class EventGoroxExpansionReward extends MovieClip
   {
      
      public var btn_ok:Btn_TextLeftGrowBlue;
      
      public var mc_title:MovieClip;
      
      public var txt_reward_1:TextField;
      
      public var txt_reward_2:TextField;
      
      public var mc_reward_1:emptyMC;
      
      public var mc_reward_2:emptyMC;
      
      public var txt_copy:TextField;
      
      public var mc_npc:MovieClip;
      
      public var txt_copy_1:TextField;
      
      public function EventGoroxExpansionReward()
      {
         super();
         addFrameScript(20,this.frame21);
      }
      
      internal function frame21() : *
      {
         stop();
      }
   }
}

