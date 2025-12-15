package com.goodgamestudios.galaxy.view.panels
{
   import com.goodgamestudios.basic.view.BasicProperties;
   import com.goodgamestudios.commanding.CommandController;
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.constants.Constants_CliendCommands;
   import com.goodgamestudios.galaxy.constants.Constants_LayoutStates;
   import com.goodgamestudios.galaxy.constants.Constants_Outerspace;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.SharedBalancing;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyWodData;
   import com.goodgamestudios.galaxy.outerspace.vo.IOuterSpaceObjectVO;
   import com.goodgamestudios.galaxy.view.components.GalaxyCheatComponent;
   import com.goodgamestudios.galaxy.view.components.GalaxyComboboxComponentSmallGrey;
   import com.goodgamestudios.galaxy.view.dialogs.alliance.GalaxyAllianceFoundingDialog;
   import com.goodgamestudios.galaxy.view.dialogs.building.GalaxyBuildingRepairAllDialog;
   import com.goodgamestudios.galaxy.view.dialogs.building.properties.GalaxyBuildingRepairAllDialogProperties;
   import com.goodgamestudios.galaxy.view.dialogs.portalwarp.GalaxyPortalLoaderComponent;
   import com.goodgamestudios.galaxy.view.panels.alliance.ownalliance.GalaxyAllianceMenuPanel;
   import com.goodgamestudios.galaxy.view.panels.globalinventory.GalaxyGlobalInventoryPanel;
   import com.goodgamestudios.galaxy.view.panels.mailbox.GalaxyInboxPanel;
   import com.goodgamestudios.galaxy.view.panels.premiumshop.GalaxyPremiumShopPanel;
   import com.goodgamestudios.galaxy.view.panels.ranking.GalaxyRankingPanel;
   import com.goodgamestudios.galaxy.view.panels.research.GalaxyResearchPanel;
   import com.goodgamestudios.galaxy.view.panels.unit.GalaxyUnitShopPanel;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   
   public class GalaxyActionPanel extends GalaxyPanel
   {
      
      public static const NAME:String = "GalaxyActionPanel";
      
      public var stationSelectionBox:GalaxyComboboxComponentSmallGrey;
      
      public var warpComponent:GalaxyPortalLoaderComponent;
      
      private var cheatComponent:GalaxyCheatComponent;
      
      public function GalaxyActionPanel(param1:DisplayObject)
      {
         super(param1);
         index = PANEL_INDEX_ACTION;
      }
      
      override protected function init() : void
      {
         super.init();
         this.warpComponent = new GalaxyPortalLoaderComponent(this.panel.warpHolder);
         this.warpComponent.radiusSize = GalaxyPortalLoaderComponent.SMALL_RADIUS_STYLE;
         this.stationSelectionBox = new GalaxyComboboxComponentSmallGrey(this.panel.stationListComponent,"",-1,16,16,134,true);
         this.initStationList();
         this.stationSelectionBox.comboboxSelectItemSignal.add(this.onSelectStation);
         this.cheatComponent = new GalaxyCheatComponent(this.panel.cheat);
         this.enableAllButtons();
      }
      
      override public function addEventsOnInit() : void
      {
         super.addEventsOnInit();
         GalaxyModel.userData.stationListChangeSignal.add(this.initStationList);
      }
      
      override public function show() : void
      {
         super.show();
         this.cheatComponent.show();
         this.onMessageDataChanged();
         this.onDamagedBuildingChange();
         this.setButtonText();
         this.warpComponent.show();
         this.setConstructionButton();
         if(GalaxyModel.tutorialData.active && Boolean(GalaxyModel.tutorialData.currentStep))
         {
            GalaxyModel.tutorialData.currentStep.initButtonsOnCloseStart();
         }
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         GalaxyModel.messageData.newMessageNotificationSignal.add(this.onMessageDataChanged);
         GalaxyModel.messageData.numOfUnreadMessagesChangedSignal.add(this.onMessageDataChanged);
         GalaxyModel.messageData.messageListChangedSignal.add(this.onMessageDataChanged);
         GalaxyModel.researchData.changeResearchProgressSignal.add(this.onResearchProgress);
         GalaxyModel.researchData.changeResearchedItemsSignal.add(this.onChangeResearch);
         GalaxyModel.unitConstructionList.changeUnitInConstructionSignal.add(this.onConstructingUnits);
         GalaxyModel.unitConstructionList.changeUnitConstructionListSignal.add(this.onChangeUnitConstructionList);
         GalaxyModel.stationData.allBuildingsRepairedSignal.add(this.onDamagedBuildingChange);
         GalaxyModel.stationData.stationDataUpdateSignal.add(this.onDamagedBuildingChange);
         GalaxyModel.premiumShopData.animateShopButton.add(this.onAnimateShopButton);
         if(GalaxyModel.tutorialData.active)
         {
            GalaxyModel.tutorialData.tutorialFinishedSignal.add(this.enableAllButtons);
         }
      }
      
      override public function hide() : void
      {
         this.warpComponent.hide();
         this.cheatComponent.hide();
         super.hide();
      }
      
      override public function removeEventsOnHide() : void
      {
         GalaxyModel.messageData.messageListChangedSignal.remove(this.onMessageDataChanged);
         GalaxyModel.messageData.numOfUnreadMessagesChangedSignal.remove(this.onMessageDataChanged);
         GalaxyModel.messageData.newMessageNotificationSignal.remove(this.onMessageDataChanged);
         GalaxyModel.researchData.changeResearchProgressSignal.remove(this.onResearchProgress);
         GalaxyModel.researchData.changeResearchedItemsSignal.remove(this.onChangeResearch);
         GalaxyModel.unitConstructionList.changeUnitInConstructionSignal.remove(this.onConstructingUnits);
         GalaxyModel.unitConstructionList.changeUnitConstructionListSignal.remove(this.onChangeUnitConstructionList);
         GalaxyModel.stationData.allBuildingsRepairedSignal.remove(this.onDamagedBuildingChange);
         GalaxyModel.stationData.stationDataUpdateSignal.remove(this.onDamagedBuildingChange);
         GalaxyModel.premiumShopData.animateShopButton.remove(this.onAnimateShopButton);
         GalaxyModel.tutorialData.tutorialFinishedSignal.remove(this.enableAllButtons);
         super.removeEventsOnHide();
      }
      
      override public function removeEventsOnDestroy() : void
      {
         super.removeEventsOnDestroy();
         this.stationSelectionBox.comboboxSelectItemSignal.remove(this.onSelectStation);
         GalaxyModel.userData.stationListChangeSignal.remove(this.initStationList);
      }
      
      public function enableAllButtons() : void
      {
         this.panel.btn_buildmenu.enableButton = true;
         this.panel.btn_outerspace.enableButton = true;
         this.panel.btn_mail.enableButton = true;
         this.panel.btn_shop.enableButton = true;
         this.panel.btn_alliance.enableButton = true;
         this.panel.btn_ranking.enableButton = true;
         this.panel.btn_inventory.enableButton = true;
         this.panel.btn_research.enableButton = true;
         this.stationSelectionBox.enabled = true;
         this.warpComponent.enabled = true;
         this.panel.btn_unitshop_progress.visible = false;
         this.panel.btn_research_progress.visible = false;
         this.setConstructionButton();
         this.setButtonText();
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
      
      private function setButtonText() : void
      {
         this.panel.btn_buildmenu.toolTipText = Constants_XML_Ids.BOTTOMHUD_TT_BUILDMENU;
         this.panel.btn_outerspace.toolTipText = Constants_XML_Ids.BOTTOMHUD_TT_SECTORMAP;
         this.panel.btn_mail.toolTipText = Constants_XML_Ids.BOTTOMHUD_TT_MAILMENU;
         this.panel.btn_shop.toolTipText = Constants_XML_Ids.BOTTOMHUD_TT_PREMIUMSHOP;
         this.panel.btn_alliance.toolTipText = Constants_XML_Ids.BOTTOMHUD_TT_ALLIANCEMENU;
         this.panel.btn_ranking.toolTipText = Constants_XML_Ids.BOTTOMHUD_TT_RANKMENU;
         this.panel.btn_inventory.toolTipText = Constants_XML_Ids.BOTTOMHUD_TT_INVENTORY;
         this.panel.btn_research.toolTipText = Constants_XML_Ids.BOTTOMHUD_TT_RESEARCHMENU;
         this.panel.btn_repairAll.toolTipText = Constants_XML_Ids.MANAGEMENTMENU_TT_REPAIR_ALL;
      }
      
      private function setConstructionButton() : void
      {
         if(GalaxyModel.stationData.unitConstructionPossible)
         {
            this.panel.btn_unitshop.toolTipText = Constants_XML_Ids.BOTTOMHUD_TT_UNITMENU;
            this.panel.btn_unitshop.enableButton = true;
            if(GalaxyModel.unitConstructionList.inConstruction)
            {
               this.onConstructingUnits([GalaxyModel.unitConstructionList.firstConstructionSlotVO.progressTimeLeftInSeconds,GalaxyModel.unitConstructionList.firstConstructionSlotVO.progressInPercent]);
            }
         }
         else
         {
            this.panel.btn_unitshop.toolTipText = Constants_XML_Ids.TUTORIAL_TT_REQUIRED_PROGRESS_SHIPYARD;
            this.panel.btn_unitshop.enableButton = false;
         }
      }
      
      private function onChangeResearch(param1:Boolean) : void
      {
         this.panel.btn_research_progress.visible = false;
      }
      
      private function onResearchProgress() : void
      {
         this.panel.btn_research_progress.visible = true;
         this.panel.btn_research_progress.progressMask.scaleX = GalaxyModel.researchData.progressInPercent;
      }
      
      private function onConstructingUnits(param1:Array) : void
      {
         var _loc2_:Number = Number(param1[1]);
         this.panel.btn_unitshop_progress.visible = true;
         this.panel.btn_unitshop_progress.progressMask.scaleX = _loc2_;
      }
      
      private function onChangeUnitConstructionList() : void
      {
         this.panel.btn_unitshop_progress.visible = false;
      }
      
      private function onMessageDataChanged() : void
      {
         if(GalaxyModel.messageData.getNumOfUnreadMessages() == 0)
         {
            this.panel.clip_mail.visible = false;
         }
         else
         {
            this.panel.clip_mail.visible = true;
            textFieldManager.setText(this.panel.clip_mail.txt_value,String(GalaxyModel.messageData.getNumOfUnreadMessages()));
         }
      }
      
      private function onDamagedBuildingChange() : void
      {
         if(layoutManager.isMyStationViewMode)
         {
            this.panel.btn_repairAll.visible = this.panel.repairPanel.visible = GalaxyModel.stationData.isABuildingDamaged;
         }
         else
         {
            this.panel.btn_repairAll.visible = this.panel.repairPanel.visible = false;
         }
      }
      
      override protected function onChangeLayoutState(param1:int) : void
      {
         switch(param1)
         {
            case Constants_LayoutStates.STATE_OUTERSPACESECTOR:
               this.panel.btn_outerspace.enableButton = true;
               this.panel.btn_outerspace.icon.gotoAndStop(2);
               this.panel.btn_outerspace.toolTipText = Constants_XML_Ids.BOTTOMHUD_TT_BASE;
               this.panel.btn_buildmenu.enableButton = false;
               this.panel.btn_research.enableButton = false;
               this.panel.btn_unitshop.enableButton = false;
               this.panel.btn_inventory.enableButton = false;
               if(GalaxyModel.tutorialData.active)
               {
                  this.panel.btn_outerspace.enableButton = false;
               }
               break;
            default:
               this.panel.btn_outerspace.icon.gotoAndStop(1);
               this.panel.btn_outerspace.toolTipText = Constants_XML_Ids.BOTTOMHUD_TT_SECTORMAP;
               if(!GalaxyModel.tutorialData.active)
               {
                  this.enableOuterSpaceButtons();
               }
         }
      }
      
      private function enableOuterSpaceButtons() : void
      {
         this.enableAllButtons();
         this.setConstructionButton();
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
         var _loc3_:Point = null;
         if(GalaxyModel.tutorialData.active)
         {
            return;
         }
         var _loc2_:Object = this.stationSelectionBox.selectedData;
         if(layoutManager.currentState == Constants_LayoutStates.STATE_USER_STATION)
         {
            if(GalaxyModel.userData.stationList.lastViewedOwnStationId != _loc2_.id)
            {
               this.joinStation(_loc2_.id);
            }
         }
         else
         {
            GalaxyModel.userData.stationList.lastViewedOwnStationId = _loc2_.id;
            _loc3_ = new Point(_loc2_.x,_loc2_.y);
            layoutManager.outerSpaceSectorScreen.outerSpaceSectorMap.camera.initViewport(_loc3_);
            GalaxyModel.outerSpaceSectorData.sectorMapWasMovedSignal.signal([Constants_Outerspace.getSectorNameByStationPosition(_loc3_.x,_loc3_.y),_loc3_]);
            GalaxyModel.outerSpaceSectorData.sectorMapMoveSignal.signal(_loc3_);
         }
      }
      
      private function joinStation(param1:int) : void
      {
         GalaxyModel.userData.stationList.lastViewedOwnStationId = param1;
         CommandController.instance.executeCommand(Constants_CliendCommands.COMMAND_JOIN_STATION,[GalaxyModel.userData.stationList.lastViewedOwnStationId]);
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         var _loc2_:GalaxyBuildingRepairAllDialogProperties = null;
         if(isLocked || isWaitingForServerMessage)
         {
            return;
         }
         if(param1.target is BasicButton && (!(param1.target as BasicButton).enabled || (param1.target as BasicButton).isSelected))
         {
            return;
         }
         super.onClick(param1);
         layoutManager.ingameUIComponentManager.hideAllIngameUIComponents();
         switch(param1.target)
         {
            case this.panel.btn_buildmenu:
               layoutManager.switchBuildModeInUserStation(true);
               break;
            case this.panel.btn_unitshop:
               this.onOpenUnitshop();
               break;
            case this.panel.btn_outerspace:
               this.panel.btn_outerspace.enableButton = false;
               layoutManager.toogleIsoAndOuterSpace();
               break;
            case this.panel.btn_mail:
               layoutManager.showPanel(GalaxyInboxPanel.NAME,new BasicProperties());
               break;
            case this.panel.btn_inventory:
               layoutManager.showPanel(GalaxyGlobalInventoryPanel.NAME,null);
               break;
            case this.panel.btn_shop:
               layoutManager.showPanel(GalaxyPremiumShopPanel.NAME);
               break;
            case this.panel.btn_research:
               this.onOpenTech();
               break;
            case this.panel.btn_alliance:
               if(GalaxyModel.ownAllianceData.playerIsAllied)
               {
                  layoutManager.showPanel(GalaxyAllianceMenuPanel.NAME);
                  break;
               }
               layoutManager.showDialog(GalaxyAllianceFoundingDialog.NAME);
               break;
            case this.panel.btn_ranking:
               layoutManager.showPanel(GalaxyRankingPanel.NAME);
               break;
            case this.panel.btn_repairAll:
               _loc2_ = new GalaxyBuildingRepairAllDialogProperties();
               _loc2_.premiumCosts = SharedBalancing.BUILDING_REPAIR_ALL_PREMIUM;
               _loc2_.isUpgradeRequest = false;
               _loc2_.isInteractingRequest = false;
               _loc2_.buildingVO = GalaxyModel.worldObjectData.createVObyWodIdAndNode(GalaxyWodData.WODS,GalaxyModel.stationData.hqWodID) as GalaxyWorldObjectVO;
               layoutManager.showDialog(GalaxyBuildingRepairAllDialog.NAME,_loc2_);
         }
      }
      
      private function onOpenUnitshop() : void
      {
         var _loc1_:GalaxyBuildingRepairAllDialogProperties = null;
         if(GalaxyModel.stationData.isFactoryInRepairProgress)
         {
            _loc1_ = new GalaxyBuildingRepairAllDialogProperties();
            _loc1_.premiumCosts = SharedBalancing.BUILDING_REPAIR_ALL_PREMIUM;
            _loc1_.isFactoryRepair = true;
            layoutManager.showDialog(GalaxyBuildingRepairAllDialog.NAME,_loc1_);
         }
         else
         {
            layoutManager.ingameUIComponentManager.hideAllIngameUIComponents();
            layoutManager.showPanel(GalaxyUnitShopPanel.NAME);
         }
      }
      
      private function onOpenTech() : void
      {
         var _loc1_:GalaxyBuildingRepairAllDialogProperties = null;
         if(GalaxyModel.stationData.isTechInRepairProgress)
         {
            _loc1_ = new GalaxyBuildingRepairAllDialogProperties();
            _loc1_.premiumCosts = SharedBalancing.BUILDING_REPAIR_ALL_PREMIUM;
            _loc1_.isTechRepair = true;
            layoutManager.showDialog(GalaxyBuildingRepairAllDialog.NAME,_loc1_);
         }
         else
         {
            layoutManager.ingameUIComponentManager.hideAllIngameUIComponents();
            layoutManager.showPanel(GalaxyResearchPanel.NAME);
         }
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
      
      public function get panel() : ActionPanel
      {
         return disp as ActionPanel;
      }
   }
}

