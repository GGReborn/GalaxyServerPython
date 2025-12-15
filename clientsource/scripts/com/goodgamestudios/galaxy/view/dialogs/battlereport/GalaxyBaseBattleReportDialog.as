package com.goodgamestudios.galaxy.view.dialogs.battlereport
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.commanding.CommandController;
   import com.goodgamestudios.galaxy.constants.Constants_CliendCommands;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.battle.GalaxyBattleLogData;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyDialog;
   import com.goodgamestudios.galaxy.view.dialogs.properties.GalaxyBattleReportDialogProperties;
   import com.goodgamestudios.stringhelper.TimeStringHelper;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   
   public class GalaxyBaseBattleReportDialog extends GalaxyDialog
   {
      
      public static const USER_LOST:String = "Lost";
      
      public static const USER_WON:String = "Won";
      
      public static const USER_RETREAT:String = "Retreat";
      
      protected var winState:String;
      
      protected var canStartSecondWave:Boolean;
      
      public function GalaxyBaseBattleReportDialog(param1:Sprite)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         this.battleReportDialog.btn_mail.toolTipText = Constants_XML_Ids.MAILMENU_TT_MESSAGE_SEND;
         this.battleReportDialog.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
         this.battleReportDialog.btn_spy.toolTipText = Constants_XML_Ids.TERMS_SPY;
         textFieldManager.saveAndSetText(this.battleReportDialog.txt_title,Constants_XML_Ids.COMBATLOG_TITLE_COMBATLOG);
      }
      
      override public function show() : void
      {
         super.show();
         this.checkSecondWaveAbility();
         this.winState = this.calculateBattleState();
         this.setDate();
         this.loadPicByState(this.winState);
         this.setMessage(this.winState);
         this.setUserInformation();
         this.setCountDownComponent();
         this.setBattleDetailsComponent();
         this.setBtns();
      }
      
      private function setDate() : void
      {
         var _loc5_:Date = null;
         var _loc6_:Number = NaN;
         var _loc1_:GalaxyBattleLogData = this.battleReportProperties.log;
         var _loc2_:String = "";
         var _loc3_:String = "";
         this.battleReportDialog.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
         this.battleReportDialog.btn_mail.toolTipText = Constants_XML_Ids.MAILMENU_TT_MESSAGE_SEND;
         if(!_loc1_.fightDate)
         {
            _loc5_ = new Date();
            _loc6_ = _loc5_.getTime() - _loc1_.startTime * 1000;
            _loc5_.setTime(_loc6_);
            _loc2_ = TimeStringHelper.getDateStringFromDate(_loc5_,GalaxyModel.languageData.getTextById);
            _loc3_ = TimeStringHelper.getTimeStringFromDate(_loc5_,GalaxyModel.languageData.getTextById);
         }
         else
         {
            _loc2_ = _loc1_.fightDate;
            _loc3_ = _loc1_.fightTime;
         }
         var _loc4_:String = _loc2_ + " | " + _loc3_;
         textFieldManager.setText(this.battleReportDialog.txt_date,_loc4_);
      }
      
      override public function hide() : void
      {
         if(GalaxyModel.tutorialData.active)
         {
            layoutManager.tutorialLayoutElementsManager.removeTutorialArrow();
         }
         super.hide();
      }
      
      private function checkSecondWaveAbility() : void
      {
         if(GalaxyModel.battleData.inBattle && this.battleReportProperties.log.canStartSecondWave && !GalaxyModel.tutorialData.active && !this.battleReportProperties.log.isMessage)
         {
            this.canStartSecondWave = true;
         }
         else
         {
            this.canStartSecondWave = false;
         }
         if(!this.battleReportProperties.log.isMessage)
         {
            GalaxyModel.battleData.battleEndSignal.add(this.onBattleEnd);
         }
      }
      
      private function onBattleEnd() : void
      {
         this.canStartSecondWave = false;
         this.setCountDownComponent();
         this.setBtns();
      }
      
      private function calculateBattleState() : String
      {
         var _loc1_:int = this.battleReportProperties.log.attackerID;
         var _loc2_:int = this.battleReportProperties.log.winnerID;
         var _loc3_:* = _loc1_ == GalaxyModel.userData.playerID;
         var _loc4_:* = _loc2_ == GalaxyModel.userData.playerID;
         var _loc5_:Boolean = this.battleReportProperties.log.isRetreat;
         if(_loc4_)
         {
            return USER_WON;
         }
         if(_loc3_)
         {
            if(_loc5_)
            {
               return USER_RETREAT;
            }
            return USER_LOST;
         }
         return USER_LOST;
      }
      
      protected function loadPicByState(param1:String) : void
      {
      }
      
      protected function setUserInformation() : void
      {
      }
      
      protected function setCountDownComponent() : void
      {
      }
      
      protected function setBattleDetailsComponent() : void
      {
      }
      
      protected function setBtns() : void
      {
      }
      
      protected function setMessage(param1:String) : void
      {
      }
      
      protected function gotoOwnStation() : void
      {
         if(!this.battleReportProperties.log.isMessage)
         {
            CommandController.instance.executeCommand(Constants_CliendCommands.COMMAND_JOIN_STATION,[GalaxyModel.userData.stationList.lastViewedOwnStationId]);
         }
      }
      
      protected function get battleReportProperties() : GalaxyBattleReportDialogProperties
      {
         return properties as GalaxyBattleReportDialogProperties;
      }
      
      private function get battleReportDialog() : MovieClip
      {
         return disp as MovieClip;
      }
   }
}

