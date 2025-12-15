package com.goodgamestudios.galaxy.model.components.ranking.honor
{
   import com.goodgamestudios.galaxy.controller.commandVO.ranking.honor.C2SHonorCyclePlayerRankingListVO;
   import com.goodgamestudios.galaxy.factories.GalaxyRewardCreator;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.honor.teaser.PlayerHonorVO;
   import com.goodgamestudios.galaxy.model.components.quest.RewardVO;
   import com.goodgamestudios.galaxy.model.components.ranking.honor.vo.HonorRankingPlayerEntryVO;
   import com.goodgamestudios.signal.NoneValueSignal;
   
   public class HonorPlayerRankingData
   {
      
      public const LIST_STEP:int = 4;
      
      public var rankingListUpdatedSignal:NoneValueSignal = new NoneValueSignal();
      
      private var _rankingList:Vector.<HonorRankingPlayerEntryVO>;
      
      private var _topRankingList:Vector.<HonorRankingPlayerEntryVO>;
      
      private var _ownHonorVO:PlayerHonorVO;
      
      private var _startRank:Number;
      
      private var _isEndOfList:Boolean;
      
      public function HonorPlayerRankingData()
      {
         super();
      }
      
      public function requestList(param1:int) : void
      {
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SHonorCyclePlayerRankingListVO(param1));
      }
      
      public function parseHRP(param1:Object) : void
      {
         this.parseOwnPlayer(param1);
         this.parseTopRankingList(param1);
         this.parseRankingList(param1);
         this.rankingListUpdatedSignal.signal();
      }
      
      private function parseRankingList(param1:Object) : void
      {
         this._startRank = param1.SR;
         this._rankingList = new Vector.<HonorRankingPlayerEntryVO>(0);
         var _loc2_:Array = param1.RL;
         this._isEndOfList = param1.EOL;
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_.length)
         {
            this._rankingList.push(this.parseRankingEntry(_loc2_[_loc3_],this._startRank + _loc3_));
            _loc3_++;
         }
      }
      
      private function parseTopRankingList(param1:Object) : void
      {
         this._topRankingList = new Vector.<HonorRankingPlayerEntryVO>(0);
         if(param1.R1 != null)
         {
            this._topRankingList.push(this.parseRankingEntry(param1.R1,1));
         }
         if(param1.R2 != null)
         {
            this._topRankingList.push(this.parseRankingEntry(param1.R2,2));
         }
         if(param1.R3 != null)
         {
            this._topRankingList.push(this.parseRankingEntry(param1.R3,3));
         }
      }
      
      private function parseOwnPlayer(param1:Object) : void
      {
         this._ownHonorVO = new PlayerHonorVO();
         this._ownHonorVO.honorPoints = param1.H;
         this._ownHonorVO.honorRanking = param1.R;
      }
      
      private function parseRankingEntry(param1:Object, param2:int) : HonorRankingPlayerEntryVO
      {
         var _loc3_:HonorRankingPlayerEntryVO = new HonorRankingPlayerEntryVO();
         _loc3_.rank = param2;
         _loc3_.allianceName = param1.AN;
         _loc3_.playerID = param1.ID;
         _loc3_.faction = param1.F;
         _loc3_.userName = param1.N;
         _loc3_.honorPoints = param1.H;
         _loc3_.rewards = this.parseReward(param1.R);
         return _loc3_;
      }
      
      private function parseReward(param1:String) : Vector.<RewardVO>
      {
         var _loc4_:String = null;
         var _loc5_:Array = null;
         var _loc6_:int = 0;
         var _loc7_:String = null;
         var _loc8_:RewardVO = null;
         var _loc2_:Vector.<RewardVO> = new Vector.<RewardVO>();
         var _loc3_:Array = param1.split(GalaxyRewardCreator.SEPERATOR_DOLLAR);
         if(_loc3_.length >= 1)
         {
            _loc3_.pop();
         }
         for each(_loc4_ in _loc3_)
         {
            _loc5_ = _loc4_.split(GalaxyRewardCreator.SEPERATOR_EXCLAMATION);
            _loc6_ = int(_loc5_.shift());
            _loc7_ = String(_loc5_.shift());
            _loc8_ = GalaxyRewardCreator.getInstance().createRewardVObyRewardType(_loc7_,_loc6_);
            _loc2_.push(_loc8_);
         }
         return _loc2_;
      }
      
      public function get rankingList() : Vector.<HonorRankingPlayerEntryVO>
      {
         return this._rankingList;
      }
      
      public function get topRankingList() : Vector.<HonorRankingPlayerEntryVO>
      {
         return this._topRankingList;
      }
      
      public function get ownHonorVO() : PlayerHonorVO
      {
         return this._ownHonorVO;
      }
      
      public function get startRank() : Number
      {
         return this._startRank;
      }
      
      public function get isEndOfList() : Boolean
      {
         return this._isEndOfList;
      }
   }
}

