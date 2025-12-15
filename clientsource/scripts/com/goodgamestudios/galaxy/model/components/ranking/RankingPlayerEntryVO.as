package com.goodgamestudios.galaxy.model.components.ranking
{
   public class RankingPlayerEntryVO
   {
      
      public var rank:int;
      
      public var playerId:int;
      
      public var factionId:int;
      
      public var playerName:String;
      
      public var playerLevel:int;
      
      public var allianceName:String;
      
      public var stationX:int;
      
      public var stationY:int;
      
      public var destroyed:int;
      
      public var xp:int;
      
      public var honor:int;
      
      public var isSearchResult:Boolean;
      
      public var isPlayer:Boolean;
      
      public function RankingPlayerEntryVO()
      {
         super();
      }
   }
}

