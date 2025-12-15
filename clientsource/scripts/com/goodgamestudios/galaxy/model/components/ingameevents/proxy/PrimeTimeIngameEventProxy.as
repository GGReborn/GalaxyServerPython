package com.goodgamestudios.galaxy.model.components.ingameevents.proxy
{
   import com.goodgamestudios.basic.model.components.BasicDialogHandler;
   import com.goodgamestudios.galaxy.constants.Constants_Time;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.GalaxyDialogHandler;
   import com.goodgamestudios.galaxy.model.components.ingameevents.interfaces.IBaseIngameEventProxy;
   import com.goodgamestudios.galaxy.model.components.ingameevents.vo.PrimeTimeIngameEventVO;
   import com.goodgamestudios.galaxy.view.dialogs.ingameevents.primeoffers.primetime.GalaxyEventPrimeTimeDialog;
   import com.goodgamestudios.galaxy.view.dialogs.ingameevents.primeoffers.primetime.GalaxyEventPrimeTimeDialogProperties;
   import com.goodgamestudios.galaxy.view.panels.ingameevents.primeoffers.primetime.GalaxyEventPrimeTimePanel;
   import com.goodgamestudios.signal.StringSignal;
   import com.goodgamestudios.stringhelper.TimeStringHelper;
   import flash.utils.getTimer;
   
   public class PrimeTimeIngameEventProxy extends BaseIngameEventProxy implements IBaseIngameEventProxy
   {
      
      private var _timerChangedSignal:StringSignal = new StringSignal();
      
      public function PrimeTimeIngameEventProxy()
      {
         super();
         baseEventVO = new PrimeTimeIngameEventVO();
      }
      
      public function setup() : void
      {
         layoutManager.uiComponentCreator.addElement(GalaxyEventPrimeTimeDialog.NAME,GalaxyEventPrimeTimeDialog,EventPrimeTimeDialog);
         layoutManager.uiComponentCreator.addElement(GalaxyEventPrimeTimePanel.NAME,GalaxyEventPrimeTimePanel,EventPrimeTimePanel);
      }
      
      public function parseSpecificEventData(param1:Object) : void
      {
         this.ingameEventVO.percentage = param1.P;
         this.ingameEventVO.isRegBonus = param1.RB == 1;
      }
      
      override public function activateEvent() : void
      {
         super.activateEvent();
         if(!GalaxyModel.tutorialData.active)
         {
            if(layoutManager.outGameState)
            {
               GalaxyModel.stationData.joinedStationFromOutGameSignal.addOnce(this.activateEvent);
            }
            else
            {
               if(!GalaxyModel.battleData.isBattleInStation && (layoutManager.isMyStationViewMode || layoutManager.isMyStationBuildMode))
               {
                  layoutManager.showPanel(GalaxyEventPrimeTimePanel.NAME,new GalaxyEventPrimeTimeDialogProperties(this));
               }
               if(!this.ingameEventVO.initDialogShown)
               {
                  GalaxyDialogHandler.getInstance().registerDialogs(GalaxyEventPrimeTimeDialog.NAME,new GalaxyEventPrimeTimeDialogProperties(this),true,BasicDialogHandler.PRIORITY_HIGH);
                  this.ingameEventVO.initDialogShown = true;
               }
            }
         }
         else
         {
            GalaxyModel.tutorialData.tutorialFinishedSignal.addOnce(this.activateEvent);
         }
      }
      
      public function showEventPanel() : void
      {
         if(!GalaxyModel.tutorialData.active)
         {
            layoutManager.showPanel(GalaxyEventPrimeTimePanel.NAME,new GalaxyEventPrimeTimeDialogProperties(this));
         }
      }
      
      override public function finishEvent() : void
      {
         super.finishEvent();
         this.timerChangedSignal.removeAll();
         GalaxyModel.tutorialData.tutorialFinishedSignal.remove(this.activateEvent);
         GalaxyModel.stationData.joinedStationFromOutGameSignal.remove(this.activateEvent);
         layoutManager.hidePanel(GalaxyEventPrimeTimePanel.NAME);
         GalaxyDialogHandler.getInstance().removeDialog(GalaxyEventPrimeTimeDialog.NAME);
         layoutManager.hideDialog(GalaxyEventPrimeTimeDialog);
      }
      
      public function update(param1:Number) : void
      {
         this._timerChangedSignal.signal(this.remainingDurationTimeString);
         if(this.remainingDurationInMilliSeconds <= 0)
         {
            GalaxyModel.ingameEventData.parseIEF({"EI":this.ingameEventVO.eventID});
         }
      }
      
      public function get remainingDurationInMilliSeconds() : Number
      {
         return this.ingameEventVO.eventRemainingTimeInMilliseconds - getTimer();
      }
      
      public function get remainingDurationTimeString() : String
      {
         return TimeStringHelper.getShortTimeString(this.remainingDurationInMilliSeconds,TimeStringHelper.HOURS_MINUTES_SECONDS_FORMAT);
      }
      
      public function get remainingDurationMinuteTimeString() : String
      {
         return TimeStringHelper.getPrimeTimeToString(this.remainingDurationInMilliSeconds * Constants_Time.MILLISEC2SEC,GalaxyModel.languageData.getTextById);
      }
      
      public function get ingameEventVO() : PrimeTimeIngameEventVO
      {
         return baseEventVO as PrimeTimeIngameEventVO;
      }
      
      public function get timerChangedSignal() : StringSignal
      {
         return this._timerChangedSignal;
      }
      
      public function get percentage() : Number
      {
         return this.ingameEventVO.percentage;
      }
   }
}

