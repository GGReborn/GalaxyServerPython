package com.goodgamestudios.galaxy.model.components.ingameevents.proxy
{
   import com.goodgamestudios.galaxy.constants.Constants_Time;
   import com.goodgamestudios.galaxy.factories.GalaxyRewardCreator;
   import com.goodgamestudios.galaxy.model.components.ingameevents.vo.BasicIngameEventVO;
   import com.goodgamestudios.galaxy.model.components.quest.RewardVO;
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   import com.goodgamestudios.signal.IntSignal;
   import flash.utils.getTimer;
   
   public class BaseIngameEventProxy
   {
      
      public var eventActivatedSignal:IntSignal = new IntSignal();
      
      public var eventFinishedSignal:IntSignal = new IntSignal();
      
      protected var baseEventVO:BasicIngameEventVO;
      
      private var _rewardList:Vector.<RewardVO>;
      
      protected var _isActive:Boolean;
      
      protected var _isDone:Boolean;
      
      public function BaseIngameEventProxy()
      {
         super();
      }
      
      public function get rewardList() : Vector.<RewardVO>
      {
         return this._rewardList;
      }
      
      public function get eventType() : String
      {
         return this.baseEventVO.eventType;
      }
      
      public function get eventID() : int
      {
         return this.baseEventVO.eventID;
      }
      
      public function get eventDuration() : Number
      {
         return this.baseEventVO.eventDuration;
      }
      
      public function get dialogName() : String
      {
         return "Galaxy" + this.baseEventVO.eventType + "Dialog";
      }
      
      final public function parseBaseEventData(param1:Object) : void
      {
         this.baseEventVO.eventDuration = param1.D;
         this.baseEventVO.eventRemainingTimeInMilliseconds = this.baseEventVO.eventDuration * Constants_Time.SEC2MILLISEC + getTimer();
         this.baseEventVO.eventID = param1.EI;
         this.baseEventVO.eventType = param1.ET;
      }
      
      protected function parseReward(param1:Array) : void
      {
         var _loc2_:RewardVO = null;
         var _loc3_:Object = null;
         this._rewardList = new Vector.<RewardVO>();
         for each(_loc3_ in param1)
         {
            _loc2_ = GalaxyRewardCreator.getInstance().createRewardVObyRewardType(_loc3_.RT,_loc3_.RA);
            this._rewardList.push(_loc2_);
         }
      }
      
      public function activateEvent() : void
      {
      }
      
      public function finishEvent() : void
      {
      }
      
      public function isDone() : Boolean
      {
         return this._isDone;
      }
      
      public function isActive() : Boolean
      {
         return this._isActive;
      }
      
      protected function get layoutManager() : GalaxyLayoutManager
      {
         return GalaxyLayoutManager.getInstance();
      }
   }
}

