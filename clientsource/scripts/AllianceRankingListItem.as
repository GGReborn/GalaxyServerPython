package
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1612")]
   public dynamic class AllianceRankingListItem extends MovieClip
   {
      
      public var txt_destroyed:TextField;
      
      public var icon_faction:Icon_Faction_Type;
      
      public var txt_diplomacy:TextField;
      
      public var txt_power:TextField;
      
      public var txt_totalHonor:TextField;
      
      public var txt_player_rank:TextField;
      
      public var txt_member_count:TextField;
      
      public var txt_xp:TextField;
      
      public var hit_name:MovieClip;
      
      public function AllianceRankingListItem()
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

