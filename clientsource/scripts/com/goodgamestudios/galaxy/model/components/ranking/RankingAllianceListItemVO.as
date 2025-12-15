package com.goodgamestudios.galaxy.model.components.ranking
{
   import com.goodgamestudios.ui.scrolllist.ScrollItemVO;
   
   public class RankingAllianceListItemVO extends ScrollItemVO
   {
      
      public var rankingAllianceVO:RankingAllianceVO;
      
      public var isSearchResult:Boolean = false;
      
      public function RankingAllianceListItemVO()
      {
         super();
      }
   }
}

