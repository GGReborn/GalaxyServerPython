package com.goodgamestudios.galaxy.view.panels.battle
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.basic.view.BasicProperties;
   import com.goodgamestudios.commanding.CommandController;
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.constants.Constants_CliendCommands;
   import com.goodgamestudios.galaxy.constants.Constants_LayoutStates;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.BaseType;
   import com.goodgamestudios.galaxy.constants.shared.SharedBalancing;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.outerspace.vo.IOuterSpaceObjectVO;
   import com.goodgamestudios.galaxy.view.components.GalaxyComboboxComponentSmallGrey;
   import com.goodgamestudios.galaxy.view.dialogs.alliance.GalaxyAllianceFoundingDialog;
   import com.goodgamestudios.galaxy.view.dialogs.portalwarp.GalaxyPortalLoaderComponent;
   import com.goodgamestudios.galaxy.view.dialogs.standard.GalaxyStandardAlertYesNoDialog;
   import com.goodgamestudios.galaxy.view.dialogs.standard.properties.GalaxyStandardAlertYesNoDialogProperties;
   import com.goodgamestudios.galaxy.view.panels.GalaxyPanel;
   import com.goodgamestudios.galaxy.view.panels.alliance.ownalliance.GalaxyAllianceMenuPanel;
   import com.goodgamestudios.galaxy.view.panels.mailbox.GalaxyInboxPanel;
   import com.goodgamestudios.galaxy.view.panels.premiumshop.GalaxyPremiumShopPanel;
   import com.goodgamestudios.galaxy.view.panels.ranking.GalaxyRankingPanel;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   
   public class GalaxyScoutPanel extends GalaxyPanel
   {
      
      public static const NAME:String = "GalaxyScoutPanel";
      
      public var stationSelectionBox:GalaxyComboboxComponentSmallGrey;
      
      private var warpComponent:GalaxyPortalLoaderComponent;
      
      public function GalaxyScoutPanel(param1:DisplayObject)
      {
         super(param1);
         index = PANEL_INDEX_SCOUT;
      }
      
      override protected function init() : void
      {
         super.init();
         this.warpComponent = new GalaxyPortalLoaderComponent(this.panel.warp_holder);
         this.warpComponent.radiusSize = GalaxyPortalLoaderComponent.SMALL_RADIUS_STYLE;
         this.stationSelectionBox = new GalaxyComboboxComponentSmallGrey(this.panel.stationListComponent,"",-1,16,16,134,true);
         this.initStationList();
         this.stationSelectionBox.comboboxSelectItemSignal.add(this.onSelectStation);
      }
      
      override public function addEventsOnInit() : void
      {
         GalaxyModel.battleData.battleStartSignal.add(this.enableInput);
         GalaxyModel.battleData.battleCancelSignal.add(this.disableInput);
         super.addEventsOnInit();
      }
      
      override public function show() : void
      {
         super.show();
         this.warpComponent.show();
         this.warpComponent.enabled = !GalaxyModel.tutorialData.active;
         this.stationSelectionBox.enabled = !GalaxyModel.tutorialData.active;
         unLockPanel();
         this.panel.btn_shop.toolTipText = Constants_XML_Ids.BOTTOMHUD_TT_PREMIUMSHOP;
         this.panel.btn_shop.enableButton = true;
         this.panel.btn_mail.toolTipText = Constants_XML_Ids.BOTTOMHUD_TT_MAILMENU;
         this.panel.btn_mail.enableButton = true;
         this.panel.btn_outerspace.toolTipText = Constants_XML_Ids.BOTTOMHUD_TT_SECTORMAP;
         this.panel.btn_outerspace.enableButton = true;
         this.panel.btn_cancel.toolTipText = Constants_XML_Ids.SPY_TT_CANCEL;
         this.panel.btn_cancel.enableButton = true;
         this.panel.btn_ranking.toolTipText = Constants_XML_Ids.BOTTOMHUD_TT_RANKMENU;
         this.panel.btn_ranking.enableButton = true;
         this.panel.btn_alliance.toolTipText = Constants_XML_Ids.BOTTOMHUD_TT_ALLIANCEMENU;
         this.panel.btn_alliance.enableButton = true;
         this.panel.btn_attack.toolTipText = Constants_XML_Ids.TERMS_ATTACK;
         this.checkPossibilityOfAttack();
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         GalaxyModel.battleData.onBattleAttackResponeSignal.add(this.onBattleAttackResponse);
         GalaxyModel.userData.stationListChangeSignal.add(this.initStationList);
         GalaxyModel.stationData.stationInfo.remainingShieldTimeSignal.add(this.updateShieldTimer);
         GalaxyModel.stationData.stationInfo.shieldLapsedSignal.add(this.checkPossibilityOfAttack);
         GalaxyModel.premiumShopData.animateShopButton.add(this.onAnimateShopButton);
      }
      
      override public function hide() : void
      {
         this.warpComponent.hide();
         super.hide();
      }
      
      override public function removeEventsOnHide() : void
      {
         GalaxyModel.battleData.onBattleAttackResponeSignal.remove(this.onBattleAttackResponse);
         GalaxyModel.stationData.stationInfo.remainingShieldTimeSignal.remove(this.updateShieldTimer);
         GalaxyModel.stationData.stationInfo.shieldLapsedSignal.remove(this.checkPossibilityOfAttack);
         GalaxyModel.userData.stationListChangeSignal.remove(this.initStationList);
         GalaxyModel.premiumShopData.animateShopButton.remove(this.onAnimateShopButton);
         super.removeEventsOnHide();
      }
      
      override public function removeEventsOnDestroy() : void
      {
         GalaxyModel.battleData.battleStartSignal.remove(this.enableInput);
         GalaxyModel.battleData.battleCancelSignal.remove(this.disableInput);
         super.removeEventsOnDestroy();
      }
      
      private function onAnimateShopButton() : void
      {
         if(!GalaxyModel.tutorialData.active)
         {
            if(this.panel.btn_shop.currentFrame == 1)
            {
               this.panel.btn_shop.frameOneAnimation.play();
            }
         }
      }
      
      private function initStationList() : void
      {
         var _loc1_:IOuterSpaceObjectVO = null;
         var _loc2_:Object = null;
         this.stationSelectionBox.clearItems();
         for each(_loc1_ in GalaxyModel.userData.stationList.list)
         {
            _loc2_ = {
               "label":_loc1_.stationNameString,
               "data":{
                  "id":_loc1_.objectID,
                  "x":_loc1_.x,
                  "y":_loc1_.y
               }
            };
            this.stationSelectionBox.addItem(_loc2_);
         }
         this.stationSelectionBox.selectItemIndex(0);
      }
      
      private function onSelectStation(param1:int) : void
      {
         var _loc2_:Object = this.stationSelectionBox.selectedData;
         GalaxyModel.userData.stationList.lastViewedOwnStationId = _loc2_.id;
         CommandController.instance.executeCommand(Constants_CliendCommands.COMMAND_JOIN_STATION,[GalaxyModel.userData.stationList.lastViewedOwnStationId]);
      }
      
      private function onBattleAttackResponse() : void
      {
         this.checkPossibilityOfAttack();
      }
      
      private function checkPossibilityOfAttack() : void
      {
         this.panel.attackNotify.visible = true;
         if(GalaxyModel.stationData.stationInfo.isShieldProtected)
         {
            textFieldManager.saveAndSetText(this.panel.attackNotify.txt_info,Constants_XML_Ids.SPY_COPY_WARNING_SHIELD,[GalaxyModel.stationData.stationInfo.formattedShieldTime]);
            this.panel.btn_attack.enableButton = false;
         }
         else if(GalaxyModel.battleData.attackerData.battleInStation)
         {
            textFieldManager.saveAndSetText(this.panel.attackNotify.txt_info,Constants_XML_Ids.SPY_COPY_WARNING_CURRENTLY_ATTACKED);
            this.panel.btn_attack.enableButton = false;
         }
         else if(GalaxyModel.ownAllianceData.playerIsAllied && GalaxyModel.ownAllianceData.isInSameAlliance(GalaxyModel.stationData.ownerPlayerID))
         {
            textFieldManager.saveAndSetText(this.panel.attackNotify.txt_info,Constants_XML_Ids.SPY_COPY_WARNING_ALLIANCE_MEMBER);
            this.panel.btn_attack.enableButton = false;
         }
         else if(!SharedBalancing.isAttackPossibleByLevel(GalaxyModel.userData.userLevel,GalaxyModel.stationData.stationInfo.ownerInfo.playerLevel))
         {
            textFieldManager.saveAndSetText(this.panel.attackNotify.txt_info,Constants_XML_Ids.SPY_COPY_WARNING_LEVEL_HIGH);
            this.panel.btn_attack.enableButton = false;
         }
         else
         {
            this.panel.attackNotify.visible = false;
            this.panel.btn_attack.enableButton = true;
         }
      }
      
      protected function updateShieldTimer(param1:String) : void
      {
         textFieldManager.saveAndSetText(this.panel.attackNotify.txt_info,Constants_XML_Ids.SPY_COPY_WARNING_SHIELD,[param1]);
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         if(isLocked)
         {
            return;
         }
         if(param1.target is BasicButton && !(param1.target as BasicButton).enabled)
         {
            return;
         }
         switch(param1.target)
         {
            case this.panel.btn_cancel:
               layoutManager.toogleIsoAndOuterSpace();
               break;
            case this.panel.btn_attack:
               this.checkOwnShield();
               break;
            case this.panel.btn_mail:
               this.onClickBtnMail();
               break;
            case this.panel.btn_shop:
               layoutManager.showPanel(GalaxyPremiumShopPanel.NAME);
               break;
            case this.panel.btn_alliance:
               if(GalaxyModel.ownAllianceData.playerIsAllied)
               {
                  layoutManager.showPanel(GalaxyAllianceMenuPanel.NAME);
                  break;
               }
               layoutManager.showDialog(GalaxyAllianceFoundingDialog.NAME);
               break;
            case this.panel.btn_outerspace:
               layoutManager.state = Constants_LayoutStates.STATE_OUTERSPACESECTOR;
               break;
            case this.panel.btn_ranking:
               layoutManager.showPanel(GalaxyRankingPanel.NAME);
         }
      }
      
      private function checkOwnShield() : void
      {
         var _loc2_:GalaxyStandardAlertYesNoDialogProperties = null;
         var _loc1_:IOuterSpaceObjectVO = GalaxyModel.stationData.stationInfo;
         if(this.userIsShielded(_loc1_.objectType))
         {
            _loc2_ = new GalaxyStandardAlertYesNoDialogProperties(Constants_XML_Ids.WARNING_TITLE_COMBAT_ATTACK_SHIELD,Constants_XML_Ids.WARNING_COPY_COMBAT_ATTACK_SHIELD,null,this.onAttack,null,null,Constants_XML_Ids.TERMS_ATTACK,GenericTextIds.BUTTON_CANCEL);
            layoutManager.showDialog(GalaxyStandardAlertYesNoDialog.NAME,_loc2_);
         }
         else
         {
            this.onAttack();
         }
      }
      
      private function userIsShielded(param1:int) : Boolean
      {
         return GalaxyModel.stationData.userShield.isShielded && param1 == BaseType.PVP;
      }
      
      private function onAttack(param1:Object = null) : void
      {
         this.panel.btn_attack.enableButton = false;
         GalaxyModel.battleData.attackEnemy();
         GalaxyModel.battleData.trackUnitAmountOnBattleStart();
      }
      
      private function onClickBtnMail() : void
      {
         layoutManager.showPanel(GalaxyInboxPanel.NAME,new BasicProperties());
      }
      
      override public function updatePosition() : void
      {
         if(Boolean(disp) && Boolean(disp.stage))
         {
            disp.y = disp.stage.stageHeight;
            disp.x = disp.stage.stageWidth / 2;
            if(env.hasNetworkBuddies)
            {
               disp.y -= Constants_Basic.BUDDY_PANEL_HEIGHT;
            }
         }
      }
      
      public function get panel() : ScoutPanel
      {
         return disp as ScoutPanel;
      }
      
      private function disableInput() : void
      {
         lockPanel();
      }
      
      private function enableInput() : void
      {
         unLockPanel();
      }
   }
}

