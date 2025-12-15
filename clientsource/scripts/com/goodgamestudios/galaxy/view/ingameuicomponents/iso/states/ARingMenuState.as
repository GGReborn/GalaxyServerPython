package com.goodgamestudios.galaxy.view.ingameuicomponents.iso.states
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.constants.Constants_LayoutStates;
   import com.goodgamestudios.galaxy.constants.Constants_Tutorial;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.SharedBalancing;
   import com.goodgamestudios.galaxy.controller.commandVO.station.C2SCancelObjectProgressVO;
   import com.goodgamestudios.galaxy.controller.commandVO.station.C2SFastCompleteObjectVO;
   import com.goodgamestudios.galaxy.controller.commandVO.station.C2SRepairObjectVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyWodData;
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   import com.goodgamestudios.galaxy.view.GalaxyToolTipManager;
   import com.goodgamestudios.galaxy.view.dialogs.building.GalaxyBuildingInfoDialog;
   import com.goodgamestudios.galaxy.view.dialogs.building.GalaxyBuildingRepairAllDialog;
   import com.goodgamestudios.galaxy.view.dialogs.building.GalaxyBuildingUpgradeDialog;
   import com.goodgamestudios.galaxy.view.dialogs.building.properties.GalaxyBuildingRepairAllDialogProperties;
   import com.goodgamestudios.galaxy.view.dialogs.worldobject.GalaxyWorldObjectCancelProgressDialog;
   import com.goodgamestudios.galaxy.view.dialogs.worldobject.properties.GalaxyWorldObjectCancelDialogProperties;
   import com.goodgamestudios.galaxy.view.dialogs.worldobject.properties.GalaxyWorldObjectDialogProperties;
   import com.goodgamestudios.galaxy.view.ingameuicomponents.iso.RingMenuBuilding;
   import com.goodgamestudios.galaxy.view.panels.premiumshop.GalaxyPremiumShopPanel;
   import com.goodgamestudios.galaxy.view.panels.premiumshop.properties.GalaxyPremiumShopPanelProperties;
   import com.goodgamestudios.galaxy.world.objects.building.basic.BasicBuilding;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.ShopComponent;
   import com.goodgamestudios.galaxy.world.vo.component.UpgradeComponent;
   import flash.events.MouseEvent;
   
   public class ARingMenuState
   {
      
      protected var ringMenuDelegator:RingMenuBuilding;
      
      public function ARingMenuState()
      {
         super();
      }
      
      public function init(param1:RingMenuBuilding) : void
      {
         this.ringMenuDelegator = param1;
      }
      
      public function initComponent() : void
      {
         this.resetBtns();
         this.setInfoBtn();
         this.setMoveBtn();
         this.setTopBtn();
         this.setBoosterButton();
         this.ringMenu.addEventListener(MouseEvent.CLICK,this.onClickRingMenu);
      }
      
      protected function resetBtns() : void
      {
         this.ringMenu.btn_booster.visible = false;
         this.ringMenu.btn_move.visible = false;
         this.ringMenu.btn_instantBuild.visible = false;
         this.ringMenu.btn_upgradeBuilding.visible = false;
         this.ringMenu.btn_cancel.visible = false;
         this.ringMenu.btn_repair.visible = false;
         this.ringMenu.btn_special.visible = false;
      }
      
      private function setInfoBtn() : void
      {
         this.ringMenu.btn_info.textId = Constants_XML_Ids.RINGMENU_TT_BUILDING_INFORMATION;
         this.ringMenu.btn_info.toolTipText = null;
         if(GalaxyModel.tutorialData.active)
         {
            this.ringMenu.btn_info.enableButton = false;
            this.ringMenu.btn_info.toolTipText = Constants_XML_Ids.TUTORIAL_TT_FOLLOW_INSTRUCTIONS;
         }
         else
         {
            this.ringMenu.btn_info.enableButton = true;
         }
      }
      
      private function setMoveBtn() : void
      {
         this.ringMenu.btn_move.visible = this.targetBuilding.buildingVO.movable;
         this.ringMenu.btn_move.toolTipText = null;
         this.ringMenu.btn_move.textId = Constants_XML_Ids.RINGMENU_TT_BUILDING_MOVE;
         if(GalaxyModel.tutorialData.active)
         {
            this.ringMenu.btn_move.toolTipText = Constants_XML_Ids.TUTORIAL_TT_FOLLOW_INSTRUCTIONS;
            this.ringMenu.btn_move.enableButton = false;
         }
         else
         {
            this.ringMenu.btn_move.enableButton = true;
         }
      }
      
      private function setTopBtn() : void
      {
         if(this.targetBuilding.build.inRepairProgress)
         {
            this.ringMenu.btn_repair.visible = true;
         }
         else if(this.targetBuilding.build.inBuildProgress || this.targetBuilding.build.inStop)
         {
            this.setInstantBuildBtn();
         }
         else if(this.ringMenuDelegator.isBuildingUpgradeAble)
         {
            this.setUpgradeBtn();
         }
      }
      
      private function setInstantBuildBtn() : void
      {
         this.ringMenu.btn_instantBuild.visible = this.ringMenu.btn_cancel.visible = this.targetBuilding.build.inBuildProgress || this.targetBuilding.build.inStop;
         this.ringMenu.btn_instantBuild.enableButton = !this.ringMenuDelegator.initByUpdate;
         this.ringMenu.btn_instantBuild.toolTipText = null;
         this.ringMenu.btn_cancel.toolTipText = null;
         if(GalaxyModel.userData.userLevel < Constants_Tutorial.UPGRADEHQ_FROM_LEVEL)
         {
            this.ringMenu.btn_instantBuild.toolTipText = Constants_XML_Ids.TUTORIAL_TT_REQUIRED_PROGRESS_PREMIUM_COMPLETE;
         }
         if(GalaxyModel.tutorialData.active)
         {
            this.ringMenu.btn_cancel.enableButton = false;
            this.ringMenu.btn_cancel.toolTipText = Constants_XML_Ids.TUTORIAL_TT_REQUIRED_PROGRESS_CANCEL;
            this.ringMenu.btn_instantBuild.enableButton = GalaxyModel.userData.userLevel >= Constants_Tutorial.UPGRADEHQ_FROM_LEVEL;
         }
         else
         {
            this.ringMenu.btn_instantBuild.enableButton = true;
            this.ringMenu.btn_cancel.enableButton = true;
         }
         this.ringMenu.btn_cancel.textId = this.targetBuilding.build.isBuilded ? Constants_XML_Ids.RINGMENU_TT_BUIDLING_CANCEL_UPGRADE : Constants_XML_Ids.RINGMENU_TT_BUIDLING_CANCEL_CONSTRUCTION;
      }
      
      private function setUpgradeBtn() : void
      {
         this.ringMenu.btn_upgradeBuilding.visible = true;
         var _loc1_:ShopComponent = this.targetBuildingUpdateVO.getComponent(ShopComponent.TYPE) as ShopComponent;
         this.ringMenu.btn_upgradeBuilding.enableButton = true;
         this.ringMenu.btn_upgradeBuilding.toolTipText = null;
         this.ringMenu.btn_upgradeBuilding.textId = Constants_XML_Ids.RINGMENU_TT_BUILDING_UPGRADE;
         if(_loc1_.requiredHqRank > GalaxyModel.stationData.hqLevel)
         {
            this.ringMenu.btn_upgradeBuilding.enableButton = false;
            this.ringMenu.btn_upgradeBuilding.toolTipText = Constants_XML_Ids.TERMS_TT_REQUIRED_STAGE_HQ + GalaxyToolTipManager.ID_PARAM_SEPERATOR + _loc1_.requiredHqRank;
         }
         if(_loc1_.costPopulationUpgrade > GalaxyModel.stationData.stationResource.freePopulation)
         {
            this.ringMenu.btn_upgradeBuilding.enableButton = false;
            this.ringMenu.btn_upgradeBuilding.toolTipText = Constants_XML_Ids.TERMS_TT_REQUIRED_POPULATION + GalaxyToolTipManager.ID_PARAM_SEPERATOR + _loc1_.costPopulationUpgrade;
         }
         if(GalaxyModel.userData.userLevel < _loc1_.requiredLevel)
         {
            this.ringMenu.btn_upgradeBuilding.enableButton = false;
            this.ringMenu.btn_upgradeBuilding.toolTipText = Constants_XML_Ids.TERMS_TT_REQUIRED_USER_LEVEL_LONG + GalaxyToolTipManager.ID_PARAM_SEPERATOR + _loc1_.requiredLevel;
         }
         this.checkSpecialBuildingSettingForUpradeButton();
         if(GalaxyModel.userData.userLevel < Constants_Tutorial.UPGRADEHQ_FROM_LEVEL)
         {
            this.ringMenu.btn_upgradeBuilding.enableButton = false;
            this.ringMenu.btn_upgradeBuilding.toolTipText = Constants_XML_Ids.TUTORIAL_TT_REQUIRED_PROGRESS_UPGRADE;
         }
         if(GalaxyModel.tutorialData.active)
         {
            switch(GalaxyModel.tutorialData.currentStepId)
            {
               case Constants_Tutorial.STEP_UPGRADE_HQ_BUILDING_TO_LEVEL_2:
               case Constants_Tutorial.STEP_UPGRADE_TITAN_RESOURCE_BUILDING_TO_LEVEL_2:
                  if(GalaxyModel.tutorialData.currentStep.toCreateElementWodId != this.targetBuilding.wodId)
                  {
                     this.ringMenu.btn_upgradeBuilding.enableButton = false;
                     this.ringMenu.btn_upgradeBuilding.toolTipText = Constants_XML_Ids.TUTORIAL_TT_REQUIRED_PROGRESS_UPGRADE;
                  }
                  break;
               default:
                  this.ringMenu.btn_upgradeBuilding.enableButton = false;
                  this.ringMenu.btn_upgradeBuilding.toolTipText = Constants_XML_Ids.TUTORIAL_TT_REQUIRED_PROGRESS_UPGRADE;
            }
         }
      }
      
      private function onUpgrade() : void
      {
         var _loc1_:GalaxyBuildingRepairAllDialogProperties = null;
         var _loc2_:GalaxyWorldObjectVO = null;
         if(GalaxyModel.stationData.isHQInRepairProgress)
         {
            _loc1_ = new GalaxyBuildingRepairAllDialogProperties();
            _loc1_.premiumCosts = SharedBalancing.BUILDING_REPAIR_ALL_PREMIUM;
            _loc1_.isUpgradeRequest = true;
            _loc2_ = GalaxyModel.worldObjectData.createVObyWodIdAndNode(GalaxyWodData.WODS,GalaxyModel.stationData.hqWodID) as GalaxyWorldObjectVO;
            _loc1_.buildingVO = _loc2_;
            this.layoutManager.showDialog(GalaxyBuildingRepairAllDialog.NAME,_loc1_);
            _loc2_.destroy();
         }
         else
         {
            this.layoutManager.showDialog(GalaxyBuildingUpgradeDialog.NAME,new GalaxyWorldObjectDialogProperties(this.targetBuilding.buildingVO));
         }
      }
      
      private function onInstantBuild(param1:BasicBuilding) : void
      {
         var _loc2_:Object = null;
         this.ringMenu.btn_instantBuild.enableButton = false;
         if(GalaxyModel.stationData.isHQInRepairProgress)
         {
            this.repairAll(true,false);
         }
         else
         {
            _loc2_ = {"OID":this.ringMenuDelegator.currentBuildingObjectID};
            GalaxyModel.smartfoxClient.sendCommandVO(new C2SFastCompleteObjectVO(_loc2_));
         }
      }
      
      protected function repairAll(param1:Boolean, param2:Boolean) : void
      {
         var _loc3_:GalaxyBuildingRepairAllDialogProperties = new GalaxyBuildingRepairAllDialogProperties();
         _loc3_.premiumCosts = SharedBalancing.BUILDING_REPAIR_ALL_PREMIUM;
         _loc3_.isUpgradeRequest = param1;
         _loc3_.isInteractingRequest = param2;
         _loc3_.buildingVO = this.targetBuilding.buildingVO;
         this.layoutManager.showDialog(GalaxyBuildingRepairAllDialog.NAME,_loc3_);
      }
      
      private function onRepairBuilding() : void
      {
         var _loc1_:Object = {"OID":this.ringMenuDelegator.currentBuildingObjectID};
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SRepairObjectVO(_loc1_));
         this.ringMenuDelegator.hide();
      }
      
      private function onCancel() : void
      {
         var _loc1_:String = null;
         var _loc2_:String = null;
         var _loc3_:String = null;
         var _loc4_:String = null;
         var _loc5_:GalaxyWorldObjectCancelDialogProperties = null;
         var _loc9_:GalaxyWorldObjectVO = null;
         var _loc6_:GalaxyWorldObjectVO = this.targetBuilding.getVisualVO() as GalaxyWorldObjectVO;
         var _loc7_:ShopComponent = _loc6_.getComponent(ShopComponent.TYPE) as ShopComponent;
         var _loc8_:Boolean = _loc7_.isPremiumOnly;
         _loc2_ = Constants_XML_Ids.WARNING_COPY_BUILDING_PLACE_CANCEL;
         _loc3_ = Constants_XML_Ids.WARNING_TT_BUILDING_PLACE_CANCEL;
         _loc4_ = Constants_XML_Ids.WARNING_BTN_BUILDING_PLACE_CANCEL;
         if(this.targetBuilding.build.isBuilded)
         {
            _loc1_ = Constants_XML_Ids.WARNING_TITLE_BUILDING_UPGRADE_CANCEL;
            _loc9_ = (this.targetBuilding.buildingVO.getComponent(UpgradeComponent.TYPE) as UpgradeComponent).upgradeVO;
         }
         else
         {
            _loc1_ = Constants_XML_Ids.WARNING_TITLE_BUILDING_PLACE_CANCEL;
            _loc9_ = this.targetBuilding.buildingVO;
         }
         _loc5_ = new GalaxyWorldObjectCancelDialogProperties(1,_loc9_,_loc1_,_loc2_,_loc4_,_loc3_,this.onCancelBuildProgress,null,GalaxyModel.buildConstructionList.changeConstructionListSignal,GenericTextIds.BUTTON_NO);
         this.layoutManager.showDialog(GalaxyWorldObjectCancelProgressDialog.NAME,_loc5_);
      }
      
      private function onCancelBuildProgress(param1:Object = null) : void
      {
         param1 = {"OID":this.ringMenuDelegator.currentBuildingObjectID};
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SCancelObjectProgressVO(param1));
         this.ringMenuDelegator.hide();
      }
      
      protected function onClickRingMenu(param1:MouseEvent) : void
      {
         if(!(param1.target is BasicButton) || !(param1.target as BasicButton).enabled)
         {
            return;
         }
         switch(param1.target)
         {
            case this.ringMenu.btn_move:
               this.targetBuilding.startDrag(false);
               if(this.layoutManager.currentState == Constants_LayoutStates.STATE_USER_STATION)
               {
                  this.layoutManager.switchBuildModeInUserStation(true);
               }
               this.ringMenuDelegator.hide();
               break;
            case this.ringMenu.btn_info:
               this.layoutManager.showDialog(GalaxyBuildingInfoDialog.NAME,new GalaxyWorldObjectDialogProperties(this.targetBuilding.buildingVO));
               this.ringMenuDelegator.hide();
               break;
            case this.ringMenu.btn_upgradeBuilding:
               this.onUpgrade();
               break;
            case this.ringMenu.btn_instantBuild:
               this.onInstantBuild(null);
               this.ringMenuDelegator.hide();
               break;
            case this.ringMenu.btn_cancel:
               this.onCancel();
               break;
            case this.ringMenu.btn_repair:
               this.onRepairBuilding();
               break;
            case this.ringMenu.btn_booster:
               this.layoutManager.showPanel(GalaxyPremiumShopPanel.NAME,new GalaxyPremiumShopPanelProperties(Constants_Basic.PREMIUM_BOOSTER));
               this.ringMenuDelegator.hide();
         }
      }
      
      public function destroy() : void
      {
         this.ringMenu.removeEventListener(MouseEvent.CLICK,this.onClickRingMenu);
      }
      
      protected function get targetBuildingUpdateVO() : GalaxyWorldObjectVO
      {
         var _loc1_:UpgradeComponent = this.targetBuilding.buildingVO.getComponent(UpgradeComponent.TYPE) as UpgradeComponent;
         return _loc1_.upgradeVO;
      }
      
      protected function checkSpecialBuildingSettingForUpradeButton() : void
      {
      }
      
      protected function setBoosterButton() : void
      {
         if(GalaxyModel.tutorialData.active)
         {
            this.ringMenu.btn_booster.enableButton = false;
            this.ringMenu.btn_booster.toolTipText = Constants_XML_Ids.TUTORIAL_TT_FOLLOW_INSTRUCTIONS;
         }
         else
         {
            this.ringMenu.btn_booster.enableButton = true;
         }
      }
      
      protected function get targetBuilding() : BasicBuilding
      {
         return this.ringMenuDelegator.targetBuilding as BasicBuilding;
      }
      
      protected function get ringMenu() : RingMenu_Building
      {
         return this.ringMenuDelegator.disp as RingMenu_Building;
      }
      
      protected function get layoutManager() : GalaxyLayoutManager
      {
         return GalaxyLayoutManager.getInstance();
      }
   }
}

