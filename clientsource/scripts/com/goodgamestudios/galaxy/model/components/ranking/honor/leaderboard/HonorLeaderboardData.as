package com.goodgamestudios.galaxy.model.components.ranking.honor.leaderboard
{
   import com.goodgamestudios.signal.NoneValueSignal;
   
   public class HonorLeaderboardData
   {
      
      public var honorPlayerLeaderboardData:HonorPlayerLeaderboardData;
      
      public var honorAllianceLeaderboardData:HonorAllianceLeaderboardData;
      
      private var _passedCycleAmountChanged:NoneValueSignal;
      
      private var _passedCycleAmount:int;
      
      public function HonorLeaderboardData()
      {
         super();
         this.honorPlayerLeaderboardData = new HonorPlayerLeaderboardData();
         this.honorAllianceLeaderboardData = new HonorAllianceLeaderboardData();
         this._passedCycleAmountChanged = new NoneValueSignal();
         this._passedCycleAmount = 0;
      }
      
      public function parseHPC(param1:Object) : void
      {
         this._passedCycleAmount = param1.C;
         this._passedCycleAmountChanged.signal();
      }
      
      public function get passedCycleAmount() : int
      {
         return this._passedCycleAmount;
      }
      
      public function get passedCycleAmountChanged() : NoneValueSignal
      {
         return this._passedCycleAmountChanged;
      }
   }
}

