package
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1743")]
   public dynamic class RankingPanel extends MovieClip
   {
      
      public var btn_close:Btn_Close;
      
      public var comp_honor_ranking:HonorRankingListLayer;
      
      public var btn_search:Btn_Search;
      
      public var btn_ranking_player:Btn_Tab_180;
      
      public var Rmkingicon:MovieClip;
      
      public var comp_player_ranking:PlayerRankingListLayer;
      
      public var btn_ranking_alliance:Btn_Tab_180;
      
      public var comp_alliance_ranking:AllianceRankingListLayer;
      
      public var bg:emptyMC;
      
      public var txt_headline:TextField;
      
      public var btn_ranking_honor:Btn_Tab_Bash;
      
      public var txt_input_searchValue:TextField;
      
      public var btn_help:Btn_Help;
      
      public function RankingPanel()
      {
         super();
      }
   }
}

