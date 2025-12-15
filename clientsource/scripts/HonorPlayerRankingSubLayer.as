package
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1710")]
   public dynamic class HonorPlayerRankingSubLayer extends MovieClip
   {
      
      public var btnLeaderboard:Btn_TextLeftGrowBlue;
      
      public var mcItemContainer:MovieClip;
      
      public var rank1:HonorPlayerRankingTopItem;
      
      public var txt_rank:TextField;
      
      public var rank2:HonorPlayerRankingTopItem;
      
      public var txt_name:TextField;
      
      public var txt_honor:TextField;
      
      public var rank3:HonorPlayerRankingTopItem;
      
      public function HonorPlayerRankingSubLayer()
      {
         super();
      }
   }
}

