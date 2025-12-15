package com.goodgamestudios.galaxy.model.components.honor.teaser
{
   import com.goodgamestudios.basic.model.components.BasicData;
   import com.goodgamestudios.galaxy.controller.commandVO.honor.C2SHonorOwnPlayerInfoVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.GalaxyDialogHandler;
   import com.goodgamestudios.galaxy.view.dialogs.honor.GalaxyHonorTeaserDialog;
   import com.goodgamestudios.galaxy.view.dialogs.properties.GalaxyHonorTeaserDialogProperties;
   import com.goodgamestudios.signal.NoneValueSignal;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class GalaxyHonorTeaserData extends BasicData
   {
      
      private const FIRST_TEASER_TIME_DIST:Number = 180000;
      
      private const SECOND_TEASTER_TIME_DIST:Number = 360000;
      
      private const THIRD_TEASER_TIME_DIST:Number = 600000;
      
      private const FOURTH_TEASER_TIME_DIST:Number = 3600000;
      
      private const DIALOG_SHOW_DURATION:Number = 30000;
      
      public var dialogSAhowDurationOverSignal:NoneValueSignal = new NoneValueSignal();
      
      private var dialogDurationTimer:Timer;
      
      private var teaserVO:PlayerHonorVO = new PlayerHonorVO();
      
      public var restTimeInMilliSeconds:Number = 1.7976931348623157e+308;
      
      public var teaserIndex:int = 0;
      
      public var teaserTimeArray:Vector.<Number> = new <Number>[this.FIRST_TEASER_TIME_DIST,this.SECOND_TEASTER_TIME_DIST,this.THIRD_TEASER_TIME_DIST,this.FOURTH_TEASER_TIME_DIST];
      
      public var isTeaserShowOver:Boolean = false;
      
      public function GalaxyHonorTeaserData()
      {
         super();
         updateInterval = 1000;
      }
      
      override public function executeUpdate(param1:Number) : void
      {
         if(this.isTeaserShowOver)
         {
            return;
         }
         super.executeUpdate(param1);
         if(this.restTimeInMilliSeconds <= param1)
         {
            this.triggerNextTeaser();
         }
      }
      
      private function triggerNextTeaser() : void
      {
         this.restTimeInMilliSeconds = Number.MAX_VALUE;
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SHonorOwnPlayerInfoVO());
      }
      
      public function parseHOP(param1:Object) : void
      {
         this.teaserVO = new PlayerHonorVO();
         this.teaserVO.honorPoints = param1.CH;
         this.teaserVO.honorRanking = param1.CHR;
         this.showDialog();
      }
      
      public function startDurationTimer() : void
      {
         this.dialogDurationTimer = new Timer(this.DIALOG_SHOW_DURATION,1);
         this.dialogDurationTimer.addEventListener(TimerEvent.TIMER,this.onDurationTimeFinished);
         this.dialogDurationTimer.start();
      }
      
      private function onDurationTimeFinished(param1:TimerEvent) : void
      {
         this.dialogDurationTimer.stop();
         this.dialogDurationTimer.removeEventListener(TimerEvent.TIMER,this.onDurationTimeFinished);
         this.dialogDurationTimer = null;
         this.dialogSAhowDurationOverSignal.signal();
      }
      
      private function showDialog() : void
      {
         GalaxyDialogHandler.getInstance().registerDialogs(GalaxyHonorTeaserDialog.NAME,new GalaxyHonorTeaserDialogProperties(this.teaserVO),true);
      }
      
      override public function destroy() : void
      {
         this.isTeaserShowOver = false;
         this.teaserIndex = 0;
         this.restTimeInMilliSeconds = Number.MAX_VALUE;
      }
   }
}

