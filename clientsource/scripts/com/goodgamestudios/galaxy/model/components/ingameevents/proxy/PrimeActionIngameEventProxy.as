package com.goodgamestudios.galaxy.model.components.ingameevents.proxy
{
   import com.goodgamestudios.basic.model.components.BasicDialogHandler;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.GalaxyDialogHandler;
   import com.goodgamestudios.galaxy.model.components.ingameevents.interfaces.IBaseIngameEventProxy;
   import com.goodgamestudios.galaxy.model.components.ingameevents.vo.PrimeActionIngameEventVO;
   import com.goodgamestudios.galaxy.view.dialogs.ingameevents.primeoffers.primeaction.GalaxyEventPrimeActionDialog;
   import com.goodgamestudios.galaxy.view.dialogs.ingameevents.primeoffers.primeaction.GalaxyEventPrimeActionDialogProperties;
   import com.goodgamestudios.galaxy.view.panels.ingameevents.primeoffers.primeaction.GalaxyEventPrimeActionPanel;
   import com.goodgamestudios.signal.StringSignal;
   import com.goodgamestudios.stringhelper.TimeStringHelper;
   import flash.utils.getTimer;
   
   public class PrimeActionIngameEventProxy extends BaseIngameEventProxy implements IBaseIngameEventProxy
   {
      
      private var _timerChangedSignal:StringSignal = new StringSignal();
      
      public function PrimeActionIngameEventProxy()
      {
         super();
         baseEventVO = new PrimeActionIngameEventVO();
      }
      
      public function setup() : void
      {
         layoutManager.uiComponentCreator.addElement(GalaxyEventPrimeActionDialog.NAME,GalaxyEventPrimeActionDialog,EventPrimeActionDialog);
         layoutManager.uiComponentCreator.addElement(GalaxyEventPrimeActionPanel.NAME,GalaxyEventPrimeActionPanel,EventPrimeActionPanel);
      }
      
      public function parseSpecificEventData(param1:Object) : void
      {
         this.ingameEventVO.percentage = (param1.C as Object).P;
      }
      
      override public function activateEvent() : void
      {
         super.activateEvent();
         GalaxyModel.costsData.primeActionStart(this.percentage);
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
                  layoutManager.showPanel(GalaxyEventPrimeActionPanel.NAME,new GalaxyEventPrimeActionDialogProperties(this));
               }
               if(!this.ingameEventVO.initDialogShown)
               {
                  GalaxyDialogHandler.getInstance().registerDialogs(GalaxyEventPrimeActionDialog.NAME,new GalaxyEventPrimeActionDialogProperties(this),true,BasicDialogHandler.PRIORITY_HIGH);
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
            layoutManager.showPanel(GalaxyEventPrimeActionPanel.NAME,new GalaxyEventPrimeActionDialogProperties(this));
         }
      }
      
      override public function finishEvent() : void
      {
         super.finishEvent();
         this.timerChangedSignal.removeAll();
         GalaxyModel.tutorialData.tutorialFinishedSignal.remove(this.activateEvent);
         GalaxyModel.stationData.joinedStationFromOutGameSignal.remove(this.activateEvent);
         layoutManager.hidePanel(GalaxyEventPrimeActionPanel.NAME);
         layoutManager.hideDialog(GalaxyEventPrimeActionDialog);
         GalaxyDialogHandler.getInstance().removeDialog(GalaxyEventPrimeActionDialog.NAME);
         GalaxyModel.costsData.primeActionEnd();
      }
      
      public function update(param1:Number) : void
      {
         this._timerChangedSignal.signal(this.remainingDurationTimeString);
      }
      
      public function get remainingDurationInMilliSeconds() : Number
      {
         return this.ingameEventVO.eventRemainingTimeInMilliseconds - getTimer();
      }
      
      public function get remainingDurationTimeString() : String
      {
         return TimeStringHelper.getShortTimeString(this.remainingDurationInMilliSeconds,TimeStringHelper.HOURS_MINUTES_SECONDS_FORMAT);
      }
      
      public function get ingameEventVO() : PrimeActionIngameEventVO
      {
         return baseEventVO as PrimeActionIngameEventVO;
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

