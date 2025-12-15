package com.goodgamestudios.galaxy.model.components.ranking.honor.leaderboard
{
   import com.goodgamestudios.galaxy.controller.commandVO.ranking.honor.leaderboard.C2SHonorAllianceAllTimeLeaderboardVO;
   import com.goodgamestudios.galaxy.controller.commandVO.ranking.honor.leaderboard.C2SHonorAllianceOneWeekLeaderboardVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.ranking.honor.leaderboard.vo.HonorAllianceAllTimeLeaderboardEntryVO;
   import com.goodgamestudios.galaxy.model.components.ranking.honor.leaderboard.vo.HonorAllianceOneWeekLeaderboardEntryVO;
   import com.goodgamestudios.signal.NoneValueSignal;
   
   public class HonorAllianceLeaderboardData
   {
      
      public var allianceAllTimeLeaderboardUpdatedSignal:NoneValueSignal = new NoneValueSignal();
      
      public var allianceOneWeekLeaderboardUpdatedSignal:NoneValueSignal = new NoneValueSignal();
      
      private var _allTimeRanks:Vector.<HonorAllianceAllTimeLeaderboardEntryVO>;
      
      private var _oneWeekRanks:Vector.<HonorAllianceOneWeekLeaderboardEntryVO>;
      
      public function HonorAllianceLeaderboardData()
      {
         super();
      }
      
      public function requestAlltimeLeaderboard() : void
      {
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SHonorAllianceAllTimeLeaderboardVO());
      }
      
      public function requestOneWeekLeaderboard(param1:int) : void
      {
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SHonorAllianceOneWeekLeaderboardVO(param1));
      }
      
      public function parseAAL(param1:Object) : void
      {
         var _loc3_:Object = null;
         this._allTimeRanks = new Vector.<HonorAllianceAllTimeLeaderboardEntryVO>(0);
         var _loc2_:int = 1;
         for each(_loc3_ in param1.L)
         {
            this._allTimeRanks.push(this.parseAllTimeRanksEntry(_loc3_,_loc2_));
            _loc2_++;
         }
         this.allianceAllTimeLeaderboardUpdatedSignal.signal();
      }
      
      public function parseAOL(param1:Object) : void
      {
         var _loc3_:Object = null;
         this._oneWeekRanks = new Vector.<HonorAllianceOneWeekLeaderboardEntryVO>(0);
         var _loc2_:int = 0;
         for each(_loc3_ in param1.L)
         {
            this._oneWeekRanks.push(this.parseOneWeekRanksEntry(_loc3_,_loc2_));
            _loc2_++;
         }
         this.allianceOneWeekLeaderboardUpdatedSignal.signal();
      }
      
      private function parseAllTimeRanksEntry(param1:Object, param2:int) : HonorAllianceAllTimeLeaderboardEntryVO
      {
         var _loc3_:HonorAllianceAllTimeLeaderboardEntryVO = new HonorAllianceAllTimeLeaderboardEntryVO();
         _loc3_.rank = param2;
         _loc3_.allianceID = param1.ID;
         _loc3_.allianceName = param1.AN;
         _loc3_.totalHonor = param1.H;
         _loc3_.gold = param1.G;
         _loc3_.silver = param1.S;
         _loc3_.bronze = param1.B;
         return _loc3_;
      }
      
      private function parseOneWeekRanksEntry(param1:Object, param2:int) : HonorAllianceOneWeekLeaderboardEntryVO
      {
         var _loc3_:HonorAllianceOneWeekLeaderboardEntryVO = new HonorAllianceOneWeekLeaderboardEntryVO();
         _loc3_.rank = param2;
         _loc3_.allianceID = param1.ID;
         _loc3_.allianceName = param1.AN;
         _loc3_.cycleHonor = param1.H;
         _loc3_.gold = param1.G;
         _loc3_.silver = param1.S;
         _loc3_.bronze = param1.B;
         return _loc3_;
      }
      
      public function get allTimeRanks() : Vector.<HonorAllianceAllTimeLeaderboardEntryVO>
      {
         return this._allTimeRanks;
      }
      
      public function get oneWeekRanks() : Vector.<HonorAllianceOneWeekLeaderboardEntryVO>
      {
         return this._oneWeekRanks;
      }
   }
}

