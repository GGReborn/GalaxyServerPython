package com.goodgamestudios.galaxy.model.components.session
{
   import com.goodgamestudios.basic.model.components.BasicSessionData;
   import com.goodgamestudios.galaxy.constants.Constants_Time;
   import com.goodgamestudios.galaxy.controller.commandVO.dailycheckin.C2SCheckinShow;
   import com.goodgamestudios.galaxy.controller.commandVO.quest.C2SShowQuestsVO;
   import com.goodgamestudios.galaxy.controller.commandVO.userdata.C2SGetSecondsTillMidnightVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.session.onlinetimereward.OnlineTimeRewardProxy;
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   import com.goodgamestudios.galaxy.view.dialogs.session.GalaxyOnlineTimeRewardDialog;
   import com.goodgamestudios.galaxy.view.panels.session.GalaxyOnlineTimeRewardButtonPanel;
   import com.goodgamestudios.observer.IUpdatable;
   import com.goodgamestudios.signal.NumberSignal;
   import flash.utils.getTimer;
   
   public class GalaxySessionData extends BasicSessionData implements IUpdatable
   {
      
      private var _milliSecondsTillEndofDay:Number;
      
      protected var nextUpdateInterval:Number = 0;
      
      protected var _updateInterval:int;
      
      public var currentOnlineTimeReward:OnlineTimeRewardProxy;
      
      public var timeTillMidnightSignal:NumberSignal = new NumberSignal();
      
      public function GalaxySessionData()
      {
         super();
         this.updateInterval = 500;
      }
      
      public function update(param1:Number) : void
      {
         if(param1 > this.nextUpdateInterval)
         {
            this.nextUpdateInterval = param1 + this.updateInterval;
            this.executeUpdate(param1);
         }
      }
      
      public function executeUpdate(param1:Number) : void
      {
         if(this.currentOnlineTimeReward)
         {
            this.currentOnlineTimeReward.update(param1);
         }
         this.timeTillMidnightSignal.signal(this.currentmilliSecondsTillMidnight);
         if(this.milliSecondsTillEndofDay > 0 && param1 >= this.milliSecondsTillEndofDay)
         {
            GalaxyModel.smartfoxClient.sendCommandVO(new C2SGetSecondsTillMidnightVO());
            GalaxyModel.smartfoxClient.sendCommandVO(new C2SCheckinShow());
            GalaxyModel.smartfoxClient.sendCommandVO(new C2SShowQuestsVO());
            this.milliSecondsTillEndofDay = param1 + 2000;
         }
      }
      
      public function parseOnlineTimeRewardData(param1:Object) : void
      {
         if(!param1)
         {
            return;
         }
         this.hideLayoutElements();
         this.currentOnlineTimeReward = new OnlineTimeRewardProxy();
         this.currentOnlineTimeReward.parseData(param1);
      }
      
      public function parseGTM(param1:Object) : void
      {
         this.milliSecondsTillEndofDay = parseInt(param1.S) * Constants_Time.SEC2MILLISEC + getTimer();
         this.milliSecondsTillEndofDay += int(Math.random() * 2000);
      }
      
      public function get currentmilliSecondsTillMidnight() : Number
      {
         return this.milliSecondsTillEndofDay - getTimer();
      }
      
      private function hideLayoutElements() : void
      {
         GalaxyLayoutManager.getInstance().hideDialog(GalaxyOnlineTimeRewardDialog);
         GalaxyLayoutManager.getInstance().hidePanel(GalaxyOnlineTimeRewardButtonPanel.NAME);
      }
      
      public function activateOnlineTimeReward(param1:Object) : void
      {
         if(!param1 || !this.currentOnlineTimeReward)
         {
            return;
         }
         var _loc2_:int = int(param1.OTWI);
         if(this.currentOnlineTimeReward.onlineTimeRewardVO.wodId != _loc2_)
         {
            this.currentOnlineTimeReward = new OnlineTimeRewardProxy();
            this.currentOnlineTimeReward.parseData(param1);
         }
         this.currentOnlineTimeReward.activateReward();
      }
      
      public function onlineTimeRewardPickedUp(param1:Object) : void
      {
         if(!param1 || !this.currentOnlineTimeReward)
         {
            return;
         }
         var _loc2_:int = int(param1.OTWI);
         if(this.currentOnlineTimeReward.onlineTimeRewardVO.wodId != _loc2_)
         {
            GalaxyLayoutManager.getInstance().hideDialog(GalaxyOnlineTimeRewardDialog);
         }
         else
         {
            this.currentOnlineTimeReward.pickedUp();
            this.destroyCurrentOnlineTimeReward();
         }
      }
      
      public function destroy() : void
      {
         this.destroyCurrentOnlineTimeReward();
      }
      
      private function destroyCurrentOnlineTimeReward() : void
      {
         if(this.currentOnlineTimeReward)
         {
            this.currentOnlineTimeReward.destroy();
            this.currentOnlineTimeReward = null;
         }
      }
      
      public function get updateInterval() : int
      {
         return this._updateInterval;
      }
      
      public function set updateInterval(param1:int) : void
      {
         this._updateInterval = param1;
      }
      
      public function get milliSecondsTillEndofDay() : Number
      {
         return this._milliSecondsTillEndofDay;
      }
      
      public function set milliSecondsTillEndofDay(param1:Number) : void
      {
         this._milliSecondsTillEndofDay = param1;
      }
   }
}

