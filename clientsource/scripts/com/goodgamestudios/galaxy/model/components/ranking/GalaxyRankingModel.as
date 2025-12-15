package com.goodgamestudios.galaxy.model.components.ranking
{
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyBasicData;
   import com.goodgamestudios.signal.NoneValueSignal;
   
   public class GalaxyRankingModel extends GalaxyBasicData
   {
      
      public static const NOSEARCHVALUE:String = "";
      
      public const PLAYER_LIST_STEP_UP:int = 5;
      
      public const PLAYER_LIST_STEP_DOWN:int = 13;
      
      public const ALLIANCE_LIST_STEP_UP:int = 5;
      
      public const ALLIANCE_LIST_STEP_DOWN:int = 13;
      
      private var _playerRankingEntries:Vector.<RankingPlayerEntryVO>;
      
      private var _allianceRankingEntries:Vector.<RankingAllianceVO>;
      
      private var _playerStartRank:int = -1;
      
      private var _allianceStartRank:int = -1;
      
      private var _lastSearchValue:String;
      
      public var rankingPlayerInfoLoadedSignal:NoneValueSignal = new NoneValueSignal();
      
      public var allianceRankingInfoLoadedSignal:NoneValueSignal = new NoneValueSignal();
      
      private var _allianceRankingIsEndOfList:Boolean;
      
      private var _playerRankingIsEndOfList:Boolean;
      
      public function GalaxyRankingModel()
      {
         super();
         this.destroy();
      }
      
      override public function destroy() : void
      {
         this._lastSearchValue = NOSEARCHVALUE;
         this._playerRankingEntries = new Vector.<RankingPlayerEntryVO>();
         this.rankingPlayerInfoLoadedSignal.signal();
         super.destroy();
      }
      
      public function parseRXP(param1:Object) : void
      {
         var _loc3_:Object = null;
         var _loc4_:RankingPlayerEntryVO = null;
         var _loc2_:int = int(param1.SR);
         this._playerRankingEntries = new Vector.<RankingPlayerEntryVO>();
         this._playerStartRank = _loc2_;
         this._playerRankingIsEndOfList = param1.EOL;
         for each(_loc3_ in param1.RL)
         {
            _loc4_ = new RankingPlayerEntryVO();
            _loc4_.rank = _loc2_++;
            _loc4_.allianceName = _loc3_.AN;
            _loc4_.factionId = _loc3_.F;
            _loc4_.playerId = _loc3_.ID;
            _loc4_.playerLevel = _loc3_.L;
            _loc4_.stationX = _loc3_.SX;
            _loc4_.stationY = _loc3_.SY;
            _loc4_.xp = _loc3_.XP;
            _loc4_.destroyed = _loc3_.D;
            _loc4_.honor = _loc3_.TH;
            _loc4_.playerName = _loc3_.N;
            if(this._lastSearchValue != NOSEARCHVALUE)
            {
               if(_loc4_.playerName.toLowerCase() == this._lastSearchValue || String(_loc4_.rank) == this._lastSearchValue || _loc4_.allianceName.toLowerCase() == this._lastSearchValue)
               {
                  _loc4_.isSearchResult = true;
               }
            }
            if(GalaxyModel.userData.playerID == _loc4_.playerId)
            {
               _loc4_.isPlayer = true;
            }
            this._playerRankingEntries.push(_loc4_);
         }
         this.rankingPlayerInfoLoadedSignal.signal();
      }
      
      public function parseRAL(param1:Object) : void
      {
         var _loc3_:Object = null;
         var _loc4_:RankingAllianceVO = null;
         var _loc2_:int = int(param1.SR);
         this._allianceStartRank = _loc2_;
         this._allianceRankingEntries = new Vector.<RankingAllianceVO>();
         this._allianceRankingIsEndOfList = param1.EOL;
         for each(_loc3_ in param1.RL)
         {
            _loc4_ = new RankingAllianceVO();
            _loc4_.rank = _loc2_++;
            _loc4_.allianceID = _loc3_.ID;
            _loc4_.faction = _loc3_.F;
            _loc4_.name = _loc3_.N;
            _loc4_.memberCount = _loc3_.MC;
            _loc4_.power = _loc3_.P;
            _loc4_.xp = _loc3_.XP;
            _loc4_.destroyed = _loc3_.D;
            _loc4_.honor = _loc3_.TH;
            if(this._lastSearchValue != NOSEARCHVALUE)
            {
               if(_loc4_.name.toLowerCase() == this._lastSearchValue || String(_loc4_.rank) == this._lastSearchValue)
               {
                  _loc4_.isSearchResult = true;
               }
            }
            if(GalaxyModel.ownAllianceData.allianceId == _loc4_.allianceID)
            {
               _loc4_.isPlayerAlliance = true;
            }
            this._allianceRankingEntries.push(_loc4_);
         }
         this.allianceRankingInfoLoadedSignal.signal();
      }
      
      public function get playerStartRank() : int
      {
         return this._playerStartRank;
      }
      
      public function get playerRankingEntries() : Vector.<RankingPlayerEntryVO>
      {
         return this._playerRankingEntries;
      }
      
      public function get allianceStartRank() : int
      {
         return this._allianceStartRank;
      }
      
      public function get allianceRankingEntries() : Vector.<RankingAllianceVO>
      {
         return this._allianceRankingEntries;
      }
      
      public function get lastSearchValue() : String
      {
         return this._lastSearchValue;
      }
      
      public function set lastSearchValue(param1:String) : void
      {
         this._lastSearchValue = param1.toLowerCase();
      }
      
      public function get allianceRankingIsEndOfList() : Boolean
      {
         return this._allianceRankingIsEndOfList;
      }
      
      public function get playerRankingIsEndOfList() : Boolean
      {
         return this._playerRankingIsEndOfList;
      }
   }
}

