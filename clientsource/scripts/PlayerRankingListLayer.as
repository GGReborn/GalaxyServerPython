package
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1640")]
   public dynamic class PlayerRankingListLayer extends MovieClip
   {
      
      public var comboBoxSelectedItemHolderHonor:emptyMC;
      
      public var icon_sector:MovieClip;
      
      public var comboBoxListItemHolderHonor:emptyMC;
      
      public var comboBoxListItemHolderDestroyed:emptyMC;
      
      public var comboBoxSelectedItemHolderDestroyed:emptyMC;
      
      public var icon_faction:MovieClip;
      
      public var txt_tite_aliance_name:TextField;
      
      public var comboBoxListItemHolderXP:emptyMC;
      
      public var comboBoxSelectedItemHolderXP:emptyMC;
      
      public var txt_title_user_name:TextField;
      
      public var icon_level:Icon_Level;
      
      public var mc_itemContainer:PlayerRankingListContainer;
      
      public var icon_rank:MovieClip;
      
      public function PlayerRankingListLayer()
      {
         super();
      }
   }
}

