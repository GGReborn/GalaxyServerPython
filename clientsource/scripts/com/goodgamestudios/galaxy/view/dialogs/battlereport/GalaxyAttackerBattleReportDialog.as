package com.goodgamestudios.galaxy.view.dialogs.battlereport
{
   import com.goodgamestudios.commanding.CommandController;
   import com.goodgamestudios.galaxy.constants.Constants_CliendCommands;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.enums.bools.TutorialArrowFlipEnum;
   import com.goodgamestudios.galaxy.constants.enums.bools.TutorialArrowMirrowEnum;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.battle.GalaxyBattleLogData;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxySendMessageDialog;
   import com.goodgamestudios.galaxy.view.dialogs.battlereport.components.GalaxyAttackerBattleDetailsInfoComponent;
   import com.goodgamestudios.galaxy.view.dialogs.battlereport.components.GalaxyAttackerCountDownComponent;
   import com.goodgamestudios.galaxy.view.dialogs.battlereport.components.GalaxyBattleReportUserInfoComponent;
   import com.goodgamestudios.galaxy.view.dialogs.properties.GalaxySendMessageDialogProperties;
   import com.goodgamestudios.galaxy.view.helper.WodPicHelper;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class GalaxyAttackerBattleReportDialog extends GalaxyBaseBattleReportDialog
   {
      
      public static const NAME:String = "GalaxyAttackerBattleReportDialog";
      
      private var countDownComponent:GalaxyAttackerCountDownComponent;
      
      private var battleDetailsComponent:GalaxyAttackerBattleDetailsInfoComponent;
      
      private var userInfoComponent:GalaxyBattleReportUserInfoComponent;
      
      public function GalaxyAttackerBattleReportDialog(param1:Sprite)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         this.countDownComponent = new GalaxyAttackerCountDownComponent(this.attackerDialog.info_second_wave);
         this.battleDetailsComponent = new GalaxyAttackerBattleDetailsInfoComponent(this.attackerDialog.attacker_details_component);
         this.userInfoComponent = new GalaxyBattleReportUserInfoComponent(this.attackerDialog.user_info);
      }
      
      override public function show() : void
      {
         super.show();
         this.checkTutorial();
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         this.addShieldExpireListener();
      }
      
      override public function removeEventsOnHide() : void
      {
         GalaxyModel.stationData.stationInfo.shieldLapsedSignal.remove(this.onStationShieldLapsed);
         super.removeEventsOnHide();
      }
      
      private function addShieldExpireListener() : void
      {
         if(!battleReportProperties.log.isMessage)
         {
            GalaxyModel.stationData.stationInfo.shieldLapsedSignal.add(this.onStationShieldLapsed);
         }
      }
      
      private function checkTutorial() : void
      {
         if(GalaxyModel.tutorialData.active)
         {
            layoutManager.tutorialLayoutElementsManager.addTutorialArrow(this.attackerDialog.btn_close,TutorialArrowMirrowEnum.DontUse,TutorialArrowFlipEnum.Use);
         }
      }
      
      private function onStationShieldLapsed() : void
      {
         if(!GalaxyModel.stationData.stationInfo.isShieldProtected)
         {
            gotoOwnStation();
            hide();
         }
      }
      
      override protected function loadPicByState(param1:String) : void
      {
         var _loc2_:String = NAME + "_" + param1;
         WodPicHelper.addWodPicWithClassName(_loc2_,this.attackerDialog.bg.picHolder);
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         if(param1.target is BasicStateButton && (param1.target as BasicStateButton).enabled == false)
         {
            return;
         }
         switch(param1.target)
         {
            case this.attackerDialog.btn_mail:
               this.onClickMail();
               break;
            case this.attackerDialog.btn_spy:
               this.onClickSpy();
               break;
            case this.attackerDialog.btn_close:
               gotoOwnStation();
               hide();
         }
      }
      
      private function onClickSpy() : void
      {
         GalaxyModel.battleData.dispose();
         var _loc1_:int = battleReportProperties.log.ownerStationID;
         CommandController.instance.executeCommand(Constants_CliendCommands.COMMAND_JOIN_STATION,[_loc1_]);
      }
      
      private function onClickMail() : void
      {
         var _loc1_:String = battleReportProperties.log.ownerName;
         var _loc2_:GalaxySendMessageDialogProperties = new GalaxySendMessageDialogProperties(_loc1_);
         layoutManager.showDialog(GalaxySendMessageDialog.NAME,_loc2_);
      }
      
      override protected function setBattleDetailsComponent() : void
      {
         this.battleDetailsComponent.show();
         this.battleDetailsComponent.setContent(battleReportProperties.log,winState);
      }
      
      override protected function setCountDownComponent() : void
      {
         if(canStartSecondWave)
         {
            this.countDownComponent.show();
         }
         else
         {
            this.countDownComponent.hide();
         }
      }
      
      override protected function setMessage(param1:String) : void
      {
         switch(param1)
         {
            case GalaxyBaseBattleReportDialog.USER_LOST:
               textFieldManager.saveAndSetText(this.attackerDialog.txt_win_message,Constants_XML_Ids.COMBATLOG_TITLE_DEFEAT);
               break;
            case GalaxyBaseBattleReportDialog.USER_RETREAT:
               textFieldManager.saveAndSetText(this.attackerDialog.txt_win_message,Constants_XML_Ids.COMBATLOG_TITLE_RETREAT);
               break;
            case GalaxyBaseBattleReportDialog.USER_WON:
               textFieldManager.saveAndSetText(this.attackerDialog.txt_win_message,Constants_XML_Ids.COMBATLOG_TITLE_VICTORY);
         }
      }
      
      override protected function setBtns() : void
      {
         if(this.enemyIsPVE)
         {
            this.attackerDialog.btn_mail.visible = false;
         }
         else
         {
            this.attackerDialog.btn_mail.visible = true;
         }
         if(canStartSecondWave)
         {
            this.attackerDialog.btn_mail.enableButton = false;
            this.attackerDialog.btn_spy.enableButton = false;
         }
         else
         {
            this.attackerDialog.btn_mail.enableButton = true;
            this.attackerDialog.btn_spy.enableButton = true;
         }
         if(GalaxyModel.tutorialData.active)
         {
            this.attackerDialog.btn_spy.enableButton = false;
            this.attackerDialog.btn_spy.toolTipText = Constants_XML_Ids.TUTORIAL_TT_REQUIRED_PROGRESS;
         }
      }
      
      private function get enemyIsPVE() : Boolean
      {
         return battleReportProperties.log.ownerID == -1;
      }
      
      override protected function setUserInformation() : void
      {
         var _loc1_:GalaxyBattleLogData = battleReportProperties.log;
         this.userInfoComponent.show();
         this.userInfoComponent.setEnemyInfo(_loc1_.ownerName,_loc1_.ownerAllianceName,_loc1_.ownerAllianceStatus,_loc1_.defenderFaction,_loc1_.ownerLevel,_loc1_.ownerStationName,_loc1_.ownerID,_loc1_.ownerStationID,_loc1_.ownerStationX,_loc1_.ownerStationY);
         this.userInfoComponent.setUserInfo(_loc1_.attackerName,_loc1_.attackerAllianceName,_loc1_.attackerAllianceStatus,_loc1_.attackerFaction,_loc1_.attackerLevel,_loc1_.attackerStationName,_loc1_.attackerID,_loc1_.attackerStationID,_loc1_.attackerStationX,_loc1_.attackerStationY);
      }
      
      private function get attackerDialog() : AttackerBattleReportDialog
      {
         return disp as AttackerBattleReportDialog;
      }
   }
}

