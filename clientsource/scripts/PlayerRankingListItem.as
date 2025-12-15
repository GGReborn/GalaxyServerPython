package
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1635")]
   public dynamic class PlayerRankingListItem extends MovieClip
   {
      
      public var txt_destroyed:TextField;
      
      public var txt_sector:TextField;
      
      public var icon_faction:Icon_Faction_Type;
      
      public var txt_totalHonor:TextField;
      
      public var txt_player_rank:TextField;
      
      public var txt_xp:TextField;
      
      public var txt_level:TextField;
      
      public var hit_name:MovieClip;
      
      public function PlayerRankingListItem()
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

