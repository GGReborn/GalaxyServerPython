package com.goodgamestudios.galaxy.model.components.dailycheckin
{
   import com.goodgamestudios.galaxy.factories.GalaxyRewardCreator;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyBasicData;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyWodData;
   import com.goodgamestudios.galaxy.model.components.basic.WodElementVO;
   import com.goodgamestudios.galaxy.model.components.dailycheckin.vo.DailyCheckinDayVO;
   import com.goodgamestudios.galaxy.model.components.dailycheckin.vo.DailyCheckinRewardVO;
   import com.goodgamestudios.galaxy.model.components.quest.RewardVO;
   import com.goodgamestudios.signal.NoneValueSignal;
   
   public class GalaxyDailyCheckinData extends GalaxyBasicData
   {
      
      private static const TOTAL_AMOUNT_DAYS_DISPLAYED:int = 42;
      
      private var _dayList:Vector.<DailyCheckinDayVO>;
      
      private var _dailyCheckinRewards:Vector.<DailyCheckinRewardVO>;
      
      private var currentYear:int;
      
      private var _currentMonth:int;
      
      private var currentDay:int;
      
      private var checkinDays:Array;
      
      private var _amountCheckinDays:int;
      
      private var _rewardsCollected:Array;
      
      private var _isCurrentDayCheckedIn:Boolean;
      
      public var calendarUpdatedSignal:NoneValueSignal = new NoneValueSignal();
      
      public function GalaxyDailyCheckinData()
      {
         super();
         this.destroy();
         updateInterval = 500;
      }
      
      private function parseRewards() : void
      {
         var _loc1_:WodElementVO = null;
         var _loc2_:String = null;
         var _loc3_:Array = null;
         var _loc4_:DailyCheckinRewardVO = null;
         var _loc5_:String = null;
         var _loc6_:Array = null;
         var _loc7_:int = 0;
         var _loc8_:String = null;
         var _loc9_:RewardVO = null;
         this._dailyCheckinRewards = new Vector.<DailyCheckinRewardVO>();
         for each(_loc1_ in GalaxyModel.worldObjectData.wodXmlElements)
         {
            if(_loc1_.node == GalaxyWodData.DAILYCHECKINS)
            {
               _loc2_ = _loc1_.xmlElement.@reward;
               _loc3_ = _loc2_.split(GalaxyRewardCreator.SEPERATOR_DOLLAR);
               _loc4_ = new DailyCheckinRewardVO();
               _loc4_.dayCount = _loc1_.xmlElement.@daycount;
               _loc4_.rewardList = new Vector.<RewardVO>();
               if(_loc3_.length >= 1)
               {
                  _loc3_.pop();
               }
               for each(_loc5_ in _loc3_)
               {
                  _loc6_ = _loc5_.split(GalaxyRewardCreator.SEPERATOR_EXCLAMATION);
                  _loc7_ = int(_loc6_.shift());
                  _loc8_ = String(_loc6_.shift());
                  _loc9_ = GalaxyRewardCreator.getInstance().createRewardVObyRewardType(_loc8_,_loc7_);
                  _loc4_.rewardList.push(_loc9_);
               }
               this._dailyCheckinRewards.push(_loc4_);
            }
         }
      }
      
      public function parseCIS(param1:Object) : void
      {
         var _loc2_:DailyCheckinDayVO = null;
         this.destroy();
         this.currentYear = parseInt(param1.Y);
         this._currentMonth = parseInt(param1.M);
         this.currentDay = parseInt(param1.D);
         this.checkinDays = param1.CD as Array;
         this._amountCheckinDays = (param1.CD as Array).length;
         this._rewardsCollected = param1.C as Array;
         var _loc3_:Date = new Date(this.currentYear,this._currentMonth - 1,1);
         var _loc4_:Date = new Date(this.currentYear,this._currentMonth - 1,_loc3_.date - 1);
         var _loc5_:int = new Date(this.currentYear,this._currentMonth,0).date;
         var _loc6_:int = _loc4_.day - 1;
         if(_loc6_ == -1)
         {
            _loc6_ = 6;
         }
         var _loc7_:int = 0;
         while(_loc7_ < _loc6_ + 1)
         {
            _loc2_ = new DailyCheckinDayVO();
            _loc2_.day = _loc4_.date - (_loc6_ - _loc7_);
            this._dayList.push(_loc2_);
            _loc7_++;
         }
         this._isCurrentDayCheckedIn = false;
         var _loc8_:int = 0;
         while(_loc8_ < _loc5_)
         {
            _loc2_ = new DailyCheckinDayVO();
            _loc2_.day = _loc3_.date + _loc8_;
            _loc2_.isCurrentMonth = true;
            if(this.checkinDays.indexOf(_loc3_.date + _loc8_) >= 0)
            {
               _loc2_.isCheckedIn = true;
            }
            if(this.currentDay == _loc3_.date + _loc8_)
            {
               _loc2_.isToday = true;
            }
            if(_loc2_.isToday && _loc2_.isCheckedIn)
            {
               this._isCurrentDayCheckedIn = true;
            }
            this._dayList.push(_loc2_);
            _loc8_++;
         }
         var _loc9_:int = TOTAL_AMOUNT_DAYS_DISPLAYED - this._dayList.length;
         var _loc10_:int = 0;
         while(_loc10_ < _loc9_)
         {
            _loc2_ = new DailyCheckinDayVO();
            _loc2_.day = _loc10_ + 1;
            this._dayList.push(_loc2_);
            _loc10_++;
         }
         this.calendarUpdatedSignal.signal();
      }
      
      public function applyDateCheat(param1:String = null, param2:String = null, param3:String = null, param4:String = null) : void
      {
         var _loc5_:Object = new Object();
         _loc5_.Y = param3;
         _loc5_.M = param2;
         _loc5_.D = param1;
         _loc5_.CD = this.checkinDays;
         _loc5_.C = this._rewardsCollected;
         _loc5_.SE = param4;
         if(!param3)
         {
            _loc5_.Y = this.currentYear;
         }
         if(!param2)
         {
            _loc5_.M = this.currentMonth;
         }
         if(!param1)
         {
            _loc5_.D = this.currentDay;
         }
         if(param4)
         {
            _loc5_.SE = param4;
         }
         this.parseCIS(_loc5_);
      }
      
      public function hasSufficientCheckinDays(param1:int) : Boolean
      {
         return GalaxyModel.dailyCheckin.amountCheckinDays >= param1;
      }
      
      public function isRewardAlreadyCollectedByDayCount(param1:int) : Boolean
      {
         return GalaxyModel.dailyCheckin.rewardsCollected.indexOf(param1) != -1;
      }
      
      public function get amountCheckinDays() : int
      {
         return this._amountCheckinDays;
      }
      
      public function get dayList() : Vector.<DailyCheckinDayVO>
      {
         return this._dayList;
      }
      
      override public function destroy() : void
      {
         super.destroy();
         this._dayList = new Vector.<DailyCheckinDayVO>();
         this.parseRewards();
      }
      
      public function get currentMonth() : int
      {
         return this._currentMonth;
      }
      
      public function get rewardsCollected() : Array
      {
         return this._rewardsCollected;
      }
      
      public function get dailyCheckinRewards() : Vector.<DailyCheckinRewardVO>
      {
         return this._dailyCheckinRewards;
      }
      
      public function get isCurrentDayCheckedIn() : Boolean
      {
         return this._isCurrentDayCheckedIn;
      }
   }
}

