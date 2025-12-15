package
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1742")]
   public dynamic class HonorRankingListLayer extends MovieClip
   {
      
      public var txt_HonorCycleTimeLeft:TextField;
      
      public var header:MovieClip;
      
      public var honorAllianceRankingListLayer:HonorAllianceRankingSubLayer;
      
      public var countdown_bg:MovieClip;
      
      public var honorPlayerRankingListLayer:HonorPlayerRankingSubLayer;
      
      public var icon_honor:Icon_Honor_Simple;
      
      public var radiobtn_alliance:HonorRankingRadioLabelButton;
      
      public var icon_rank:MovieClip;
      
      public var radiobtn_player:HonorRankingRadioLabelButton;
      
      public function HonorRankingListLayer()
      {
         super();
      }
   }
}

