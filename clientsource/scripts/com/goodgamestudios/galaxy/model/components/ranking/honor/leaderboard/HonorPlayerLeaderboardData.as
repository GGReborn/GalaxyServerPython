package com.goodgamestudios.galaxy.model.components.ranking.honor.leaderboard
{
   import com.goodgamestudios.galaxy.controller.commandVO.ranking.honor.leaderboard.C2SHonorPlayerAllTimeLeaderboardVO;
   import com.goodgamestudios.galaxy.controller.commandVO.ranking.honor.leaderboard.C2SHonorPlayerOneWeekLeaderboardVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.ranking.honor.leaderboard.vo.HonorPlayerAlltimeLeaderboardEntryVO;
   import com.goodgamestudios.galaxy.model.components.ranking.honor.leaderboard.vo.HonorPlayerOneWeekLeaderboardEntryVO;
   import com.goodgamestudios.signal.NoneValueSignal;
   
   public class HonorPlayerLeaderboardData
   {
      
      public var playerAllTimeLeaderboardUpdatedSignal:NoneValueSignal = new NoneValueSignal();
      
      public var playerOneWeekLeaderboardUpdatedSignal:NoneValueSignal = new NoneValueSignal();
      
      private var _allTimeRanks:Vector.<HonorPlayerAlltimeLeaderboardEntryVO>;
      
      private var _oneWeekRanks:Vector.<HonorPlayerOneWeekLeaderboardEntryVO>;
      
      public function HonorPlayerLeaderboardData()
      {
         super();
      }
      
      public function requestAlltimeLeaderboard() : void
      {
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SHonorPlayerAllTimeLeaderboardVO());
      }
      
      public function requestOneWeekLeaderboard(param1:int) : void
      {
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SHonorPlayerOneWeekLeaderboardVO(param1));
      }
      
      public function parsePAL(param1:Object) : void
      {
         var _loc3_:Object = null;
         this._allTimeRanks = new Vector.<HonorPlayerAlltimeLeaderboardEntryVO>(0);
         var _loc2_:int = 1;
         for each(_loc3_ in param1.L)
         {
            this._allTimeRanks.push(this.parseAllTimeRanksEntry(_loc3_,_loc2_));
            _loc2_++;
         }
         this.playerAllTimeLeaderboardUpdatedSignal.signal();
      }
      
      public function parsePOL(param1:Object) : void
      {
         var _loc3_:Object = null;
         this._oneWeekRanks = new Vector.<HonorPlayerOneWeekLeaderboardEntryVO>(0);
         var _loc2_:int = 0;
         for each(_loc3_ in param1.L)
         {
            this._oneWeekRanks.push(this.parseOneWeekRanksEntry(_loc3_,_loc2_));
            _loc2_++;
         }
         this.playerOneWeekLeaderboardUpdatedSignal.signal();
      }
      
      private function parseAllTimeRanksEntry(param1:Object, param2:int) : HonorPlayerAlltimeLeaderboardEntryVO
      {
         var _loc3_:HonorPlayerAlltimeLeaderboardEntryVO = new HonorPlayerAlltimeLeaderboardEntryVO();
         _loc3_.rank = param2;
         _loc3_.playerID = param1.ID;
         _loc3_.playerName = param1.N;
         _loc3_.allianceName = param1.AN;
         _loc3_.totalHonor = param1.H;
         _loc3_.gold = param1.G;
         _loc3_.silver = param1.S;
         _loc3_.bronze = param1.B;
         return _loc3_;
      }
      
      private function parseOneWeekRanksEntry(param1:Object, param2:int) : HonorPlayerOneWeekLeaderboardEntryVO
      {
         var _loc3_:HonorPlayerOneWeekLeaderboardEntryVO = new HonorPlayerOneWeekLeaderboardEntryVO();
         _loc3_.rank = param2;
         _loc3_.playerID = param1.ID;
         _loc3_.playerName = param1.N;
         _loc3_.allianceName = param1.AN;
         _loc3_.cycleHonor = param1.H;
         _loc3_.gold = param1.G;
         _loc3_.silver = param1.S;
         _loc3_.bronze = param1.B;
         return _loc3_;
      }
      
      public function get allTimeRanks() : Vector.<HonorPlayerAlltimeLeaderboardEntryVO>
      {
         return this._allTimeRanks;
      }
      
      public function get oneWeekRanks() : Vector.<HonorPlayerOneWeekLeaderboardEntryVO>
      {
         return this._oneWeekRanks;
      }
   }
}

