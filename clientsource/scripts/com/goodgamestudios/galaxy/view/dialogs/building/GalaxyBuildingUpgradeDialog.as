package com.goodgamestudios.galaxy.view.dialogs.building
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_Alliance;
   import com.goodgamestudios.galaxy.constants.Constants_Time;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.enums.bools.TutorialArrowFlipEnum;
   import com.goodgamestudios.galaxy.constants.enums.bools.TutorialArrowMirrowEnum;
   import com.goodgamestudios.galaxy.constants.enums.bools.TutorialArrowUseBoundsEnum;
   import com.goodgamestudios.galaxy.constants.enums.bools.UseAdditionalPremiumEnum;
   import com.goodgamestudios.galaxy.constants.enums.bools.UseInstantEnum;
   import com.goodgamestudios.galaxy.constants.shared.SharedBalancing;
   import com.goodgamestudios.galaxy.constants.shared.SharedConstants;
   import com.goodgamestudios.galaxy.controller.commandVO.station.C2SUpgradeObjectVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.PremiumButtonModel;
   import com.goodgamestudios.galaxy.model.components.alliance.vo.AllianceEffectVO;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyWodData;
   import com.goodgamestudios.galaxy.model.components.tutorial.steps.UpgradeHqBuildingToLevel2;
   import com.goodgamestudios.galaxy.view.GalaxyToolTipManager;
   import com.goodgamestudios.galaxy.view.components.GalaxyWorldObjectInfoComponent;
   import com.goodgamestudios.galaxy.view.components.wolist.GalaxyModuleWOListComponent;
   import com.goodgamestudios.galaxy.view.components.wovalue.GalaxyWOValueCompareComponent;
   import com.goodgamestudios.galaxy.view.components.wovalue.GalaxyWOValueRequierementsComponent;
   import com.goodgamestudios.galaxy.view.components.wovalue.GalaxyWOValueResourceComponent;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyBuySlotDialog;
   import com.goodgamestudios.galaxy.view.dialogs.module.GalaxyModuleActivateDialog;
   import com.goodgamestudios.galaxy.view.dialogs.notenough.GalaxyNotEnoughPremiumDialog;
   import com.goodgamestudios.galaxy.view.dialogs.notenough.GalaxyNotEnoughResourcesWithVEDialog;
   import com.goodgamestudios.galaxy.view.dialogs.properties.GalaxyActivateModulDialogProperties;
   import com.goodgamestudios.galaxy.view.dialogs.properties.GalaxyBuySlotDialogProperties;
   import com.goodgamestudios.galaxy.view.dialogs.properties.GalaxyUseAdditionalPremiumWithVEDialogProperties;
   import com.goodgamestudios.galaxy.view.dialogs.standard.GalaxyStandardOkDialog;
   import com.goodgamestudios.galaxy.view.dialogs.standard.properties.GalaxyStandardOkDialogProperties;
   import com.goodgamestudios.galaxy.view.dialogs.standard.properties.GalaxyStandardYesNoDialogProperties;
   import com.goodgamestudios.galaxy.view.dialogs.worldobject.GalaxyWorldObjectDialog;
   import com.goodgamestudios.galaxy.view.dialogs.worldobject.layers.GalaxyWorldObjectAmmoInfoCompareComponent;
   import com.goodgamestudios.galaxy.view.dialogs.worldobject.properties.GalaxyWorldObjectDialogProperties;
   import com.goodgamestudios.galaxy.view.helper.WodPicHelper;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.BaseDefinitionComponent;
   import com.goodgamestudios.galaxy.world.vo.component.BuildComponent;
   import com.goodgamestudios.galaxy.world.vo.component.ModulesComponent;
   import com.goodgamestudios.galaxy.world.vo.component.ShopComponent;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.StringComponent;
   import com.goodgamestudios.isocore.vo.VisualVO;
   import com.goodgamestudios.stringhelper.TimeStringHelper;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class GalaxyBuildingUpgradeDialog extends GalaxyWorldObjectDialog
   {
      
      public static const NAME:String = "GalaxyBuildingUpgradeDialog";
      
      private var moduleList:GalaxyModuleWOListComponent;
      
      private var infoComponent:GalaxyWorldObjectInfoComponent;
      
      private var valueComponent:GalaxyWOValueCompareComponent;
      
      private var ammoInfoCompareComponent:GalaxyWorldObjectAmmoInfoCompareComponent;
      
      private var requirementComponent:GalaxyWOValueRequierementsComponent;
      
      private var premiumButton:PremiumButtonModel;
      
      private var rentSlotToUpgrade:Boolean;
      
      public function GalaxyBuildingUpgradeDialog(param1:Sprite)
      {
         super(param1);
         this.moduleList = new GalaxyModuleWOListComponent(this.dialog.moduleList);
         this.infoComponent = new GalaxyWorldObjectInfoComponent(this.dialog);
         this.valueComponent = new GalaxyWOValueCompareComponent(this.dialog.valueComponent);
         this.ammoInfoCompareComponent = new GalaxyWorldObjectAmmoInfoCompareComponent(this.dialog.ammoComponent);
         this.infoComponent.scaleWidth = 219;
         this.infoComponent.scaleHeight = 192;
      }
      
      public static function onTutorialOpen() : void
      {
         GalaxyModel.tutorialData.currentStep.processUserInteraction(onTutorialOpen);
      }
      
      override protected function init() : void
      {
         super.init();
         textFieldManager.saveAndSetText(this.dialog.txt_headline,Constants_XML_Ids.WINDOW_TITLE_BUILDING_UPGRADE);
      }
      
      override protected function applyProperties() : void
      {
         super.applyProperties();
         this.cloneVO();
         this.rentSlotToUpgrade = false;
         this.fillValuesAndRequirements();
         this.validateModuleList();
      }
      
      override public function show() : void
      {
         super.show();
         this.infoComponent.show();
         this.requirementComponent.show();
         this.valueComponent.show();
         this.setupButtons();
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         this.moduleList.onItemClickSignal.add(this.onModuleItemClicked);
         GalaxyModel.moduleData.changedBoughtModulesSignal.add(this.onBoughtModules);
      }
      
      override public function hide() : void
      {
         if(GalaxyModel.tutorialData.active)
         {
            layoutManager.tutorialLayoutElementsManager.removeTutorialArrow();
         }
         this.infoComponent.hide();
         this.requirementComponent.hide();
         this.valueComponent.hide();
         this.ammoInfoCompareComponent.hide();
         this.premiumButton.destroy();
         super.hide();
      }
      
      override public function removeEventsOnHide() : void
      {
         this.moduleList.onItemClickSignal.remove(this.onModuleItemClicked);
         GalaxyModel.moduleData.changedBoughtModulesSignal.remove(this.onBoughtModules);
         super.removeEventsOnHide();
      }
      
      private function onBoughtModules() : void
      {
         this.fillValuesAndRequirements();
         this.validateModuleList();
      }
      
      private function cloneVO() : void
      {
         var _loc1_:int = dialogProperties.vo.objectID;
         dialogProperties.vo = GalaxyModel.worldObjectData.createVObyWodIdAndNode(GalaxyWodData.WODS,dialogProperties.vo.wodId) as GalaxyWorldObjectVO;
         dialogProperties.vo.objectID = _loc1_;
      }
      
      private function fillValuesAndRequirements() : void
      {
         this.valueComponent.addCompareValues(dialogProperties.vo,upgradeVO);
         var _loc1_:GalaxyWOValueResourceComponent = new GalaxyWOValueResourceComponent(this.dialog.resourceComponent);
         _loc1_.addValues(upgradeVO);
         this.requirementComponent = new GalaxyWOValueRequierementsComponent(this.dialog.requirementComponent);
         this.requirementComponent.addValues(upgradeVO);
         var _loc2_:int = this.dialog.resourceComponent.y + this.dialog.resourceComponent.txt_resources.height + 5;
         _loc2_ += _loc1_.collectValues(upgradeVO).length * (this.dialog.resourceComponent.v0.height + 5);
         this.dialog.requirementComponent.y = _loc2_;
         if(this.ammoInfoCompareComponent.hasAmmo(dialogProperties.vo))
         {
            this.ammoInfoCompareComponent.show();
            this.ammoInfoCompareComponent.setContent(dialogProperties.vo,upgradeVO);
         }
         else
         {
            this.ammoInfoCompareComponent.hide();
         }
      }
      
      private function setupButtons() : void
      {
         var _loc1_:Number = this.calcTime();
         var _loc2_:Number = SharedBalancing.calcPremiumForTimeInSeconds(_loc1_,GalaxyModel.userData.userXP);
         this.dialog.btn_upgrade.toolTipText = Constants_XML_Ids.BUTTONS_BTN_UPGRADE + GalaxyToolTipManager.ID_PARAM_SEPERATOR + TimeStringHelper.getShortTimeStringBySeconds(_loc1_,TimeStringHelper.HOURS_MINUTES_SECONDS_FORMAT);
         textFieldManager.saveAndSetText(this.dialog.btn_upgrade.textField,Constants_XML_Ids.RINGMENU_TT_BUILDING_UPGRADE);
         textFieldManager.saveAndSetText(this.dialog.btn_upgradeInstant.textField,Constants_XML_Ids.BUTTON_PREMIUM_COMPLETE);
         var _loc3_:BaseDefinitionComponent = dialogProperties.vo.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
         textFieldManager.saveAndSetText(this.dialog.txt_title,_loc3_.baseID + Constants_XML_Ids.BUILDING_NAME);
         this.infoComponent.setInfoText(_loc3_.baseID + Constants_XML_Ids.BUILDING_DESCRIPTION);
         this.premiumButton = new PremiumButtonModel(this.dialog.btn_upgradeInstant);
         this.premiumButton.premiumCosts = _loc2_;
         if(GalaxyModel.tutorialData.active)
         {
            this.dialog.btn_help.toolTipText = Constants_XML_Ids.TUTORIAL_TT_FOLLOW_INSTRUCTIONS;
            this.dialog.btn_help.enableButton = false;
         }
         else
         {
            this.dialog.btn_help.toolTipText = GenericTextIds.COMMON_HELP;
            this.dialog.btn_help.enableButton = true;
         }
         if(GalaxyModel.tutorialData.active)
         {
            this.dialog.btn_close.enableButton = false;
            this.dialog.btn_close.toolTipText = Constants_XML_Ids.TUTORIAL_TT_FOLLOW_INSTRUCTIONS;
            this.dialog.btn_upgradeInstant.enableButton = false;
            this.dialog.btn_upgradeInstant.toolTipText = Constants_XML_Ids.TUTORIAL_TT_FOLLOW_INSTRUCTIONS;
            layoutManager.tutorialLayoutElementsManager.addTutorialArrow(this.dialog.btn_upgrade,TutorialArrowMirrowEnum.DontUse,TutorialArrowFlipEnum.DontUse,-30,-10,TutorialArrowUseBoundsEnum.DontUse);
            if(GalaxyModel.tutorialData.currentStep is UpgradeHqBuildingToLevel2)
            {
               layoutManager.tutorialLayoutElementsManager.spotOnElement(this.dialog.btn_upgrade);
            }
            onTutorialOpen();
         }
         else
         {
            this.dialog.btn_close.enableButton = true;
            this.dialog.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
            this.dialog.btn_upgradeInstant.enableButton = true;
            this.dialog.btn_upgradeInstant.toolTipText = Constants_XML_Ids.TERMS_TT_PREMIUM_COMPLETE;
         }
      }
      
      private function validateModuleList() : void
      {
         var _loc2_:BaseDefinitionComponent = null;
         var _loc1_:ModulesComponent = dialogProperties.vo.getComponent(ModulesComponent.TYPE) as ModulesComponent;
         if(_loc1_)
         {
            _loc2_ = dialogProperties.vo.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
            this.fillModules(_loc2_.baseID);
            this.moduleList.show();
            this.dialog.moduleList.visible = true;
         }
         else
         {
            this.moduleList.hide();
            this.dialog.moduleList.visible = false;
         }
         this.updatePosition();
         updateBackground();
      }
      
      private function fillModules(param1:int) : void
      {
         this.moduleList.changeBaseId(param1);
         this.moduleList.fillItemsByGroup();
      }
      
      override protected function addPic() : void
      {
         var _loc1_:StringComponent = upgradeVO.getComponent(StringComponent.TYPE) as StringComponent;
         WodPicHelper.addWodPicWithClassName(_loc1_.getPreviewClipClassName,worldObjectInfoDialog.assetHolder);
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         if(param1.target is BasicButton && !(param1.target as BasicButton).enabled)
         {
            return;
         }
         super.onClick(param1);
         switch(param1.target)
         {
            case this.dialog.btn_upgrade:
               this.checkResources(UseInstantEnum.DontUse);
               this.hide();
               layoutManager.ingameUIComponentManager.hideAllIngameUIComponents();
               break;
            case this.dialog.btn_upgradeInstant:
               this.checkResources(UseInstantEnum.Use);
               this.hide();
               layoutManager.ingameUIComponentManager.hideAllIngameUIComponents();
               break;
            case this.dialog.btn_close:
               this.hide();
               layoutManager.ingameUIComponentManager.hideAllIngameUIComponents();
               break;
            case this.dialog.btn_help:
               showSimpleHelpDialog(GalaxyBuildingInfoDialog.NAME,dialogProperties.vo.type);
         }
      }
      
      private function onModuleItemClicked(param1:VisualVO) : void
      {
         layoutManager.showDialog(GalaxyModuleActivateDialog.NAME,new GalaxyActivateModulDialogProperties(param1.wodId,dialogProperties.vo.wodId));
      }
      
      private function calcTime() : Number
      {
         var _loc1_:BuildComponent = upgradeVO.getComponent(BuildComponent.TYPE) as BuildComponent;
         var _loc2_:Number = _loc1_.buildDurationFromXml;
         var _loc3_:int = 0;
         var _loc4_:AllianceEffectVO = GalaxyModel.ownAllianceData.getEffectByType(Constants_Alliance.EFFECT_TIME_BONUS_BUILDING_BUILD);
         if(_loc4_)
         {
            _loc3_ = _loc4_.value;
         }
         var _loc5_:int = GalaxyModel.playerBooster.buildSpeedBoost;
         _loc2_ -= Math.round(_loc3_ / 100 * _loc2_);
         return _loc2_ - Math.round(_loc5_ / 100 * _loc2_);
      }
      
      private function checkResources(param1:UseInstantEnum) : void
      {
         var _loc3_:int = 0;
         var _loc2_:ShopComponent = upgradeVO.getComponent(ShopComponent.TYPE) as ShopComponent;
         if(param1.bool == true && GalaxyModel.userData.premium < Math.ceil(_loc2_.modifiedCostPremium))
         {
            layoutManager.showDialog(GalaxyNotEnoughPremiumDialog.NAME,new GalaxyStandardYesNoDialogProperties(Constants_XML_Ids.WARNING_TITLE_NOT_ENOUGH_PREMIUM,Constants_XML_Ids.WARNING_COPY_NOT_ENOUGH_PREMIUM,controller.onClickMoreMoney,null,null,GenericTextIds.BUTTON_YES,GenericTextIds.BUTTON_CLOSE));
            return;
         }
         if(!param1.bool && !GalaxyModel.buildConstructionList.hasFreeSlots && GalaxyModel.buildConstructionList.allSlotsBought())
         {
            this.hide();
            layoutManager.showDialog(GalaxyStandardOkDialog.NAME,new GalaxyStandardOkDialogProperties(GenericTextIds.ALERT_INFORMATION,Constants_XML_Ids.ALERT_COPY_BUILDSLOTS_OCCUPIED,null,"",[SharedConstants.MAX_BUILDING_SLOTS]));
            this.rentSlotToUpgrade = false;
            return;
         }
         if(!param1.bool && !GalaxyModel.buildConstructionList.hasFreeSlots && !GalaxyModel.buildConstructionList.allSlotsBought())
         {
            _loc3_ = SharedBalancing.CONSTRUCTION_SLOT_RENT_TIME * Constants_Time.SEC2DAYS;
            layoutManager.showDialog(GalaxyBuySlotDialog.NAME,new GalaxyBuySlotDialogProperties(GalaxyModel.costsData.getFinalCostsPremium(SharedBalancing.CONSTRUCTION_SLOT_RENT_PREMIUM),this.onBuySlotCommand,Constants_XML_Ids.REQUEST_TITLE_BUILDSLOT,Constants_XML_Ids.REQUEST_COPY_BUILDSLOT_ALERT,_loc3_.toString(),this.onAbortBuySlot));
            return;
         }
         if(!GalaxyModel.stationData.stationResource.playerHasEnoughRessourcesToBuy(_loc2_))
         {
            this.createNotEnoughResourcesDialog(param1);
            return;
         }
         this.onUpgrade(UseAdditionalPremiumEnum.DontUse,param1,this.upgradeDialogProperties.vo);
      }
      
      private function createNotEnoughResourcesDialog(param1:UseInstantEnum) : void
      {
         var _loc2_:Number = SharedBalancing.calcPremiumForTimeInSeconds(this.calcTime(),GalaxyModel.userData.userXP);
         var _loc3_:Number = GalaxyModel.costsData.getFinalCostsPremium(_loc2_);
         var _loc4_:ShopComponent = upgradeVO.getComponent(ShopComponent.TYPE) as ShopComponent;
         var _loc5_:GalaxyUseAdditionalPremiumWithVEDialogProperties = new GalaxyUseAdditionalPremiumWithVEDialogProperties();
         _loc5_.shopComponent = _loc4_;
         _loc5_.useAdditionalPremium = UseAdditionalPremiumEnum.Use;
         _loc5_.instant = param1;
         _loc5_.functionConfirm = this.onUpgrade;
         _loc5_.vo = this.upgradeDialogProperties.vo;
         if(param1.bool == true)
         {
            _loc5_.basePremium = _loc3_;
         }
         else if(param1.bool == false)
         {
            _loc5_.basePremium = 0;
         }
         layoutManager.showDialog(GalaxyNotEnoughResourcesWithVEDialog.NAME,_loc5_);
      }
      
      private function onUpgrade(param1:UseAdditionalPremiumEnum, param2:UseInstantEnum, param3:GalaxyWorldObjectVO) : void
      {
         upgradeVO.objectID = param3.objectID;
         var _loc4_:Object = {
            "OID":param3.objectID,
            "I":param2.bool,
            "UAP":param1.bool,
            "RS":this.rentSlotToUpgrade
         };
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SUpgradeObjectVO(_loc4_));
         this.hide();
      }
      
      private function onBuySlotCommand(param1:Object = null) : void
      {
         var _loc2_:ShopComponent = null;
         if(GalaxyModel.userData.premium < GalaxyModel.costsData.getFinalCostsPremium(SharedBalancing.CONSTRUCTION_SLOT_RENT_PREMIUM))
         {
            this.rentSlotToUpgrade = false;
            layoutManager.hideAllDialogs();
            layoutManager.showDialog(GalaxyNotEnoughPremiumDialog.NAME,new GalaxyStandardYesNoDialogProperties(Constants_XML_Ids.WARNING_TITLE_NOT_ENOUGH_PREMIUM,Constants_XML_Ids.WARNING_COPY_NOT_ENOUGH_PREMIUM,controller.onClickMoreMoney,null,null,GenericTextIds.BUTTON_OKAY,GenericTextIds.BUTTON_NO));
         }
         else
         {
            this.rentSlotToUpgrade = true;
            _loc2_ = upgradeVO.getComponent(ShopComponent.TYPE) as ShopComponent;
            if(!GalaxyModel.stationData.stationResource.playerHasEnoughRessourcesToBuy(_loc2_))
            {
               this.createNotEnoughResourcesDialog(UseInstantEnum.DontUse);
               return;
            }
            this.onUpgrade(UseAdditionalPremiumEnum.DontUse,UseInstantEnum.DontUse,this.upgradeDialogProperties.vo);
         }
      }
      
      private function onAbortBuySlot(param1:Object = null) : void
      {
         this.rentSlotToUpgrade = false;
         layoutManager.hideAllDialogs();
      }
      
      override public function updatePosition() : void
      {
         super.updatePosition();
         if(!this.dialog.moduleList.visible)
         {
            disp.y += this.dialog.moduleList.height / 3;
            bg.y -= this.dialog.moduleList.height / 3;
         }
      }
      
      protected function get upgradeDialogProperties() : GalaxyWorldObjectDialogProperties
      {
         return properties as GalaxyWorldObjectDialogProperties;
      }
      
      protected function get dialog() : GalaxyBuildingUpgrade
      {
         return disp as GalaxyBuildingUpgrade;
      }
   }
}

