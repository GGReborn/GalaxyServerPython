package com.goodgamestudios.galaxy.view.dialogs.battlereport
{
   import com.goodgamestudios.commanding.CommandController;
   import com.goodgamestudios.galaxy.constants.Constants_CliendCommands;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.battle.GalaxyBattleLogData;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxySendMessageDialog;
   import com.goodgamestudios.galaxy.view.dialogs.battlereport.components.GalaxyBattleReportUserInfoComponent;
   import com.goodgamestudios.galaxy.view.dialogs.battlereport.components.GalaxyDefenderBattleDetailsInfoComponent;
   import com.goodgamestudios.galaxy.view.dialogs.battlereport.components.GalaxyDefenderCountdownComponent;
   import com.goodgamestudios.galaxy.view.dialogs.properties.GalaxySendMessageDialogProperties;
   import com.goodgamestudios.galaxy.view.helper.WodPicHelper;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class GalaxyDefenderBattleReportDialog extends GalaxyBaseBattleReportDialog
   {
      
      public static const NAME:String = "GalaxyDefenderBattleReportDialog";
      
      private var countDownComponent:GalaxyDefenderCountdownComponent;
      
      private var battleDetailsComponent:GalaxyDefenderBattleDetailsInfoComponent;
      
      private var userInfoComponent:GalaxyBattleReportUserInfoComponent;
      
      public function GalaxyDefenderBattleReportDialog(param1:Sprite)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         this.countDownComponent = new GalaxyDefenderCountdownComponent(this.defenderDialog.info_second_wave);
         this.battleDetailsComponent = new GalaxyDefenderBattleDetailsInfoComponent(this.defenderDialog.defender_details_component);
         this.userInfoComponent = new GalaxyBattleReportUserInfoComponent(this.defenderDialog.user_info);
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         this.addShieldExpireListener();
      }
      
      private function addShieldExpireListener() : void
      {
         if(!battleReportProperties.log.isMessage)
         {
            GalaxyModel.stationData.userShield.shieldChangeSignal.add(this.onStationShieldLapsed);
         }
      }
      
      override public function removeEventsOnHide() : void
      {
         GalaxyModel.stationData.userShield.shieldChangeSignal.remove(this.onStationShieldLapsed);
         super.removeEventsOnHide();
      }
      
      private function onStationShieldLapsed() : void
      {
         if(!GalaxyModel.stationData.userShield.isShielded)
         {
            gotoOwnStation();
            hide();
         }
      }
      
      override protected function loadPicByState(param1:String) : void
      {
         var _loc2_:String = NAME + "_" + param1;
         WodPicHelper.addWodPicWithClassName(_loc2_,this.defenderDialog.bg.picHolder);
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
            case this.defenderDialog.btn_mail:
               this.onClickMail();
               break;
            case this.defenderDialog.btn_spy:
               this.onClickSpy();
               break;
            case this.defenderDialog.btn_close:
               gotoOwnStation();
               hide();
         }
      }
      
      private function onClickSpy() : void
      {
         var _loc1_:int = battleReportProperties.log.attackerStationID;
         CommandController.instance.executeCommand(Constants_CliendCommands.COMMAND_JOIN_STATION,[_loc1_]);
      }
      
      private function onClickMail() : void
      {
         var _loc1_:String = battleReportProperties.log.attackerName;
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
               textFieldManager.saveAndSetText(this.defenderDialog.txt_win_message,Constants_XML_Ids.COMBATLOG_TITLE_DEFEAT);
               break;
            case GalaxyBaseBattleReportDialog.USER_RETREAT:
               textFieldManager.saveAndSetText(this.defenderDialog.txt_win_message,Constants_XML_Ids.COMBATLOG_TITLE_VICTORY);
               break;
            case GalaxyBaseBattleReportDialog.USER_WON:
               textFieldManager.saveAndSetText(this.defenderDialog.txt_win_message,Constants_XML_Ids.COMBATLOG_TITLE_VICTORY);
         }
      }
      
      override protected function setBtns() : void
      {
         if(canStartSecondWave)
         {
            this.defenderDialog.btn_mail.enableButton = false;
            this.defenderDialog.btn_spy.enableButton = false;
            this.defenderDialog.btn_close.enableButton = false;
         }
         else
         {
            this.defenderDialog.btn_mail.enableButton = true;
            this.defenderDialog.btn_spy.enableButton = true;
            this.defenderDialog.btn_close.enableButton = true;
         }
      }
      
      override protected function setUserInformation() : void
      {
         var _loc1_:GalaxyBattleLogData = battleReportProperties.log;
         this.userInfoComponent.show();
         this.userInfoComponent.setUserInfo(_loc1_.ownerName,_loc1_.ownerAllianceName,_loc1_.ownerAllianceStatus,_loc1_.defenderFaction,_loc1_.ownerLevel,_loc1_.ownerStationName,_loc1_.ownerID,_loc1_.ownerStationID,_loc1_.ownerStationX,_loc1_.ownerStationY);
         this.userInfoComponent.setEnemyInfo(_loc1_.attackerName,_loc1_.attackerAllianceName,_loc1_.attackerAllianceStatus,_loc1_.attackerFaction,_loc1_.attackerLevel,_loc1_.attackerStationName,_loc1_.attackerID,_loc1_.attackerStationID,_loc1_.attackerStationX,_loc1_.attackerStationY);
      }
      
      private function get defenderDialog() : DefenderBattleReportDialog
      {
         return disp as DefenderBattleReportDialog;
      }
   }
}

