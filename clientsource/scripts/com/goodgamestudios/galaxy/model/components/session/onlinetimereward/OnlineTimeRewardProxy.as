package com.goodgamestudios.galaxy.model.components.session.onlinetimereward
{
   import com.goodgamestudios.galaxy.constants.Constants_Time;
   import com.goodgamestudios.galaxy.factories.GalaxyRewardCreator;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.basic.WodElementVO;
   import com.goodgamestudios.galaxy.model.components.quest.RewardVO;
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   import com.goodgamestudios.galaxy.view.panels.session.GalaxyOnlineTimeRewardButtonPanel;
   import com.goodgamestudios.signal.NoneValueSignal;
   import com.goodgamestudios.signal.StringSignal;
   import com.goodgamestudios.stringhelper.TimeStringHelper;
   import flash.utils.getTimer;
   
   public class OnlineTimeRewardProxy
   {
      
      private var _onlineTimeRewardVO:OnlineTimeRewardVO;
      
      public var timerChangedSignal:StringSignal = new StringSignal();
      
      public var readySignal:NoneValueSignal = new NoneValueSignal();
      
      public var pickedUpSignal:NoneValueSignal = new NoneValueSignal();
      
      public function OnlineTimeRewardProxy()
      {
         super();
      }
      
      public function parseData(param1:Object) : void
      {
         this._onlineTimeRewardVO = new OnlineTimeRewardVO();
         var _loc2_:int = int(param1.OTWI);
         this.parseXMLElement(_loc2_);
         this.onlineTimeRewardVO.timeLeftInSeconds = param1.TLS * Constants_Time.SEC2MILLISEC + getTimer();
         this.onlineTimeRewardVO.ready = String(param1.IR) == "true";
         if(!GalaxyModel.battleData.battleState.isDefender() && !GalaxyModel.battleData.battleState.isObserver())
         {
            GalaxyLayoutManager.getInstance().showPanel(GalaxyOnlineTimeRewardButtonPanel.NAME);
         }
      }
      
      public function activateReward() : void
      {
         this.onlineTimeRewardVO.ready = true;
         this.readySignal.signal();
      }
      
      public function pickedUp() : void
      {
         this.pickedUpSignal.signal();
      }
      
      private function parseXMLElement(param1:int) : void
      {
         var _loc2_:WodElementVO = null;
         var _loc3_:XML = null;
         if(GalaxyModel.worldObjectData.searchVOByWOD(param1))
         {
            _loc2_ = GalaxyModel.worldObjectData.wodXmlElements[param1];
            _loc3_ = _loc2_.xmlElement;
            this.onlineTimeRewardVO.wodId = parseInt(_loc3_.attribute("wodID"));
            this.parseReward(_loc3_.attribute("reward"));
            return;
         }
         throw new Error("No OnlineTimeReward found under " + param1);
      }
      
      private function parseReward(param1:String) : void
      {
         var _loc3_:String = null;
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         var _loc6_:String = null;
         var _loc7_:RewardVO = null;
         this.onlineTimeRewardVO.rewards = new Vector.<RewardVO>();
         var _loc2_:Array = param1.split(GalaxyRewardCreator.SEPERATOR_DOLLAR);
         if(_loc2_.length >= 1)
         {
            _loc2_.pop();
         }
         for each(_loc3_ in _loc2_)
         {
            _loc4_ = _loc3_.split(GalaxyRewardCreator.SEPERATOR_EXCLAMATION);
            _loc5_ = int(_loc4_.shift());
            _loc6_ = String(_loc4_.shift());
            _loc7_ = GalaxyRewardCreator.getInstance().createRewardVObyRewardType(_loc6_,_loc5_);
            this.onlineTimeRewardVO.rewards.push(_loc7_);
         }
      }
      
      public function get onlineTimeRewardVO() : OnlineTimeRewardVO
      {
         return this._onlineTimeRewardVO;
      }
      
      public function get remainingDurationInSeconds() : Number
      {
         return (this.onlineTimeRewardVO.timeLeftInSeconds - getTimer()) * Constants_Time.MILLISEC2SEC;
      }
      
      public function get remainingDurationTimeString() : String
      {
         return TimeStringHelper.getShortTimeString(this.remainingDurationInSeconds * Constants_Time.SEC2MILLISEC,TimeStringHelper.HOURS_MINUTES_SECONDS_FORMAT);
      }
      
      public function update(param1:Number) : void
      {
         if(!this.onlineTimeRewardVO.ready)
         {
            this.timerChangedSignal.signal(this.remainingDurationTimeString);
         }
      }
      
      public function destroy() : void
      {
         this.timerChangedSignal.removeAll();
         this.readySignal.removeAll();
         this.pickedUpSignal.removeAll();
      }
   }
}

