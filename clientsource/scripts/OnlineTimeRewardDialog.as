package
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1890")]
   public dynamic class OnlineTimeRewardDialog extends MovieClip
   {
      
      public var btn_close:Btn_Close;
      
      public var btn_ok:Btn_TextLeftGrowBlue_Big;
      
      public var counter:MovieClip;
      
      public var reward1:OnlineTimeRewardContainer;
      
      public var reward2:OnlineTimeRewardContainer;
      
      public var reward3:OnlineTimeRewardContainer;
      
      public var npcHolder:emptyMC;
      
      public var txt_title:TextField;
      
      public var txt_copy:TextField;
      
      public var txt_reward:TextField;
      
      public function OnlineTimeRewardDialog()
      {
         super();
      }
   }
}

