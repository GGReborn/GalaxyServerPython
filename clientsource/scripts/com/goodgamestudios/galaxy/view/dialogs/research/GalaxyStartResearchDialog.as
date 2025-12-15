package com.goodgamestudios.galaxy.view.dialogs.research
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_Alliance;
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.constants.Constants_Time;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.enums.bools.TutorialArrowFlipEnum;
   import com.goodgamestudios.galaxy.constants.enums.bools.TutorialArrowMirrowEnum;
   import com.goodgamestudios.galaxy.constants.enums.bools.TutorialArrowUseBoundsEnum;
   import com.goodgamestudios.galaxy.constants.enums.bools.UseAdditionalPremiumEnum;
   import com.goodgamestudios.galaxy.constants.enums.bools.UseInstantEnum;
   import com.goodgamestudios.galaxy.constants.shared.SharedBalancing;
   import com.goodgamestudios.galaxy.controller.commandVO.research.C2SFastCompleteResearchVO;
   import com.goodgamestudios.galaxy.controller.commandVO.research.C2SStartResearchVO;
   import com.goodgamestudios.galaxy.factories.GalaxyWorldObjectCreator;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.GalaxyDialogHandler;
   import com.goodgamestudios.galaxy.model.components.PremiumButtonModel;
   import com.goodgamestudios.galaxy.model.components.alliance.vo.AllianceEffectVO;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyWodData;
   import com.goodgamestudios.galaxy.view.GalaxyToolTipManager;
   import com.goodgamestudios.galaxy.view.components.GalaxyWorldObjectInfoComponent;
   import com.goodgamestudios.galaxy.view.components.wolist.GalaxyModuleWOListComponent;
   import com.goodgamestudios.galaxy.view.components.wovalue.GalaxyWOValueCompareComponent;
   import com.goodgamestudios.galaxy.view.components.wovalue.GalaxyWOValueResearchRequierementsComponent;
   import com.goodgamestudios.galaxy.view.components.wovalue.GalaxyWOValueResourceComponent;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyDialog;
   import com.goodgamestudios.galaxy.view.dialogs.building.GalaxyBuildingInfoDialog;
   import com.goodgamestudios.galaxy.view.dialogs.module.GalaxyModuleActivateDialog;
   import com.goodgamestudios.galaxy.view.dialogs.notenough.GalaxyNotEnoughPremiumDialog;
   import com.goodgamestudios.galaxy.view.dialogs.notenough.GalaxyNotEnoughResourcesDialog;
   import com.goodgamestudios.galaxy.view.dialogs.properties.GalaxyActivateModulDialogProperties;
   import com.goodgamestudios.galaxy.view.dialogs.properties.GalaxyUseAdditionalPremiumDialogProperties;
   import com.goodgamestudios.galaxy.view.dialogs.standard.properties.GalaxyStandardYesNoDialogProperties;
   import com.goodgamestudios.galaxy.view.dialogs.unit.GalaxyUnitInfoDialog;
   import com.goodgamestudios.galaxy.view.dialogs.worldobject.layers.GalaxyWorldObjectAmmoInfoCompareComponent;
   import com.goodgamestudios.galaxy.view.dialogs.worldobject.properties.GalaxyWorldObjectDialogProperties;
   import com.goodgamestudios.galaxy.view.helper.WodPicHelper;
   import com.goodgamestudios.galaxy.view.panels.research.GalaxyResearchPanel;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.BaseDefinitionComponent;
   import com.goodgamestudios.galaxy.world.vo.component.BuildComponent;
   import com.goodgamestudios.galaxy.world.vo.component.LevelComponent;
   import com.goodgamestudios.galaxy.world.vo.component.ModulesComponent;
   import com.goodgamestudios.galaxy.world.vo.component.ResearchComponent;
   import com.goodgamestudios.galaxy.world.vo.component.ShopComponent;
   import com.goodgamestudios.galaxy.world.vo.component.UpgradeComponent;
   import com.goodgamestudios.galaxy.world.vo.component.XPComponent;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.BuildingStringComponent;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.StringComponent;
   import com.goodgamestudios.isocore.vo.VisualVO;
   import com.goodgamestudios.stringhelper.TimeStringHelper;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class GalaxyStartResearchDialog extends GalaxyDialog
   {
      
      public static const NAME:String = "GalaxyStartResearchDialog";
      
      private var moduleList:GalaxyModuleWOListComponent;
      
      private var currentWorldObjectResearchVO:GalaxyWorldObjectVO;
      
      private var currentWorldObjectConcreteVO:GalaxyWorldObjectVO;
      
      private var toResearchWorldObjectVO:GalaxyWorldObjectVO;
      
      private var toResearchWorldObjectConcreteVO:GalaxyWorldObjectVO;
      
      private var infoComponent:GalaxyWorldObjectInfoComponent;
      
      private var valueComponent:GalaxyWOValueCompareComponent;
      
      private var requirementComponent:GalaxyWOValueResearchRequierementsComponent;
      
      private var resourceComponent:GalaxyWOValueResourceComponent;
      
      private var ammoInfoCompareComponent:GalaxyWorldObjectAmmoInfoCompareComponent;
      
      private var premiumButton:PremiumButtonModel;
      
      public function GalaxyStartResearchDialog(param1:Sprite)
      {
         super(param1);
         this.moduleList = new GalaxyModuleWOListComponent(this.dialog.moduleList);
         this.infoComponent = new GalaxyWorldObjectInfoComponent(this.dialog);
         this.valueComponent = new GalaxyWOValueCompareComponent(this.dialog.valueComponent);
         this.resourceComponent = new GalaxyWOValueResourceComponent(this.dialog.resourceComponent);
         this.ammoInfoCompareComponent = new GalaxyWorldObjectAmmoInfoCompareComponent(this.dialog.ammoComponent);
         this.infoComponent.scaleWidth = 222;
         this.infoComponent.scaleHeight = 194;
      }
      
      override protected function init() : void
      {
         super.init();
         this.requirementComponent = new GalaxyWOValueResearchRequierementsComponent(this.dialog.requirementComponent);
         this.dialog.btn_help.enableButton = true;
         this.dialog.btn_help.toolTipText = GenericTextIds.COMMON_HELP;
      }
      
      override public function show() : void
      {
         super.show();
         this.premiumButton = new PremiumButtonModel(this.dialog.btn_instant);
         textFieldManager.saveAndSetText(this.dialog.btn_instant.textField,Constants_XML_Ids.BUTTON_PREMIUM_COMPLETE);
         textFieldManager.saveAndSetText(this.dialog.btn_build.textField,Constants_XML_Ids.RESEARCH_TT_RESEARCH);
         textFieldManager.saveAndSetText(this.dialog.txt_headline,Constants_XML_Ids.RESEARCHMENU_TITLE_RESEARCH);
         this.requirementComponent.show();
         this.valueComponent.show();
         this.infoComponent.show();
         this.fillItem();
         this.basicInit();
         GalaxyDialogHandler.getInstance().blockDialogs = true;
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         this.moduleList.onItemClickSignal.add(this.onModuleItemClicked);
         GalaxyModel.moduleData.changedBoughtModulesSignal.add(this.refillModules);
         GalaxyModel.researchData.changeResearchProgressSignal.add(this.onResearchProgress);
      }
      
      override public function hide() : void
      {
         this.infoComponent.hide();
         this.requirementComponent.hide();
         this.valueComponent.hide();
         this.ammoInfoCompareComponent.hide();
         if(this.currentWorldObjectResearchVO)
         {
            this.currentWorldObjectResearchVO.destroy();
            this.currentWorldObjectResearchVO = null;
            this.currentWorldObjectConcreteVO.destroy();
            this.currentWorldObjectConcreteVO = null;
         }
         if(this.toResearchWorldObjectVO)
         {
            this.toResearchWorldObjectVO.destroy();
            this.toResearchWorldObjectVO = null;
            this.toResearchWorldObjectConcreteVO.destroy();
            this.toResearchWorldObjectConcreteVO = null;
         }
         this.premiumButton.destroy();
         GalaxyDialogHandler.getInstance().blockDialogs = false;
         super.hide();
      }
      
      override public function removeEventsOnHide() : void
      {
         this.moduleList.onItemClickSignal.remove(this.onModuleItemClicked);
         GalaxyModel.moduleData.changedBoughtModulesSignal.remove(this.refillModules);
         GalaxyModel.researchData.changeResearchProgressSignal.remove(this.onResearchProgress);
         GalaxyModel.researchData.researchCompletedSignal.remove(this.onResearchComplete);
         super.removeEventsOnHide();
      }
      
      override public function destroy() : void
      {
         this.moduleList.destroy();
         this.moduleList.hide();
         if(GalaxyModel.tutorialData.active)
         {
            layoutManager.tutorialLayoutElementsManager.removeTutorialArrow();
         }
         super.destroy();
      }
      
      private function refillModules() : void
      {
         this.moduleList.fillItemsByGroup();
         this.fillItem();
      }
      
      private function onModuleItemClicked(param1:VisualVO) : void
      {
         layoutManager.showDialog(GalaxyModuleActivateDialog.NAME,new GalaxyActivateModulDialogProperties(param1.wodId,this.currentWorldObjectConcreteVO.wodId));
      }
      
      private function fillItem() : void
      {
         var _loc8_:UpgradeComponent = null;
         this.currentWorldObjectResearchVO = GalaxyModel.worldObjectData.createVObyWodIdAndNode(GalaxyWodData.TECHS,this.dialogProperties.vo.wodId) as GalaxyWorldObjectVO;
         var _loc1_:ResearchComponent = this.currentWorldObjectResearchVO.getComponent(ResearchComponent.TYPE) as ResearchComponent;
         this.currentWorldObjectConcreteVO = GalaxyModel.worldObjectData.createVObyWOD(_loc1_.unlocksWodID) as GalaxyWorldObjectVO;
         var _loc2_:BaseDefinitionComponent = (this.currentWorldObjectConcreteVO as GalaxyWorldObjectVO).getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
         this.setTextAndPic();
         var _loc3_:Boolean = GalaxyModel.researchData.isItemResearched(this.currentWorldObjectResearchVO.type,_loc2_.baseID);
         if(_loc3_)
         {
            _loc8_ = this.currentWorldObjectResearchVO.getComponent(UpgradeComponent.TYPE) as UpgradeComponent;
            this.toResearchWorldObjectVO = _loc8_.upgradeVO;
         }
         else
         {
            this.toResearchWorldObjectVO = GalaxyModel.worldObjectData.createVObyWodIdAndNode(GalaxyWodData.TECHS,this.dialogProperties.vo.wodId) as GalaxyWorldObjectVO;
         }
         if(this.hasItemReachedMaxResearchLevel)
         {
            this.onItemReachedMaxResearchLevel();
            this.requirementComponent.addValues(null);
            this.resourceComponent.addValues(null);
            return;
         }
         var _loc4_:ResearchComponent = this.toResearchWorldObjectVO.getComponent(ResearchComponent.TYPE) as ResearchComponent;
         var _loc5_:ShopComponent = this.toResearchWorldObjectVO.getComponent(ShopComponent.TYPE) as ShopComponent;
         this.toResearchWorldObjectConcreteVO = GalaxyModel.worldObjectData.createVObyWOD(_loc4_.unlocksWodID) as GalaxyWorldObjectVO;
         var _loc6_:BuildComponent = this.toResearchWorldObjectVO.getComponent(BuildComponent.TYPE) as BuildComponent;
         this.setResearchTimeAndInstantCost(_loc6_);
         if(GalaxyModel.stationData.techLevel < _loc5_.requiredTechRank)
         {
            this.dialog.btn_build.enableButton = false;
            this.dialog.btn_instant.enableButton = false;
            this.dialog.btn_build.toolTipText = Constants_XML_Ids.TERMS_TT_REQUIRED_STAGE_RESEARCHBUILDING + GalaxyToolTipManager.ID_PARAM_SEPERATOR + _loc5_.requiredTechRank;
            this.dialog.btn_instant.toolTipText = Constants_XML_Ids.TERMS_TT_REQUIRED_STAGE_RESEARCHBUILDING + GalaxyToolTipManager.ID_PARAM_SEPERATOR + _loc5_.requiredTechRank;
         }
         else if(GalaxyModel.researchData.inProgress && GalaxyModel.researchData.inProgressWodId == this.toResearchWorldObjectVO.wodId)
         {
            this.dialog.btn_build.enableButton = false;
            this.dialog.btn_build.toolTipText = Constants_XML_Ids.RESEARCHMENU_TT_SLOT_RESEARCH_IMPOSSIBLE_ACTIVE;
            this.dialog.btn_instant.enableButton = true;
            this.dialog.btn_instant.toolTipText = Constants_XML_Ids.TERMS_TT_PREMIUM_COMPLETE;
            GalaxyModel.researchData.researchCompletedSignal.addOnce(this.onResearchComplete);
         }
         else if(GalaxyModel.researchData.inProgress && GalaxyModel.researchData.inProgressWodId != this.toResearchWorldObjectVO.wodId)
         {
            this.dialog.btn_build.enableButton = false;
            this.dialog.btn_build.toolTipText = Constants_XML_Ids.RESEARCH_TT_SLOT_RESEARCH_IMPOSSIBLE;
            this.dialog.btn_instant.enableButton = true;
            this.dialog.btn_instant.toolTipText = Constants_XML_Ids.TERMS_TT_PREMIUM_COMPLETE;
         }
         else
         {
            if(!_loc3_)
            {
               this.onFirstItemNotReserached();
               this.enableButtons();
               return;
            }
            this.enableButtons();
         }
         this.valueComponent.addCompareValues(this.currentWorldObjectConcreteVO,this.toResearchWorldObjectConcreteVO);
         var _loc7_:XPComponent = this.toResearchWorldObjectVO.getComponent(XPComponent.TYPE) as XPComponent;
         this.valueComponent.gainXPValue = _loc7_.xp;
         this.requirementComponent.addValues(this.toResearchWorldObjectVO);
         this.resourceComponent.addValues(this.toResearchWorldObjectVO);
         if(this.ammoInfoCompareComponent.hasAmmo(this.currentWorldObjectConcreteVO))
         {
            this.ammoInfoCompareComponent.show();
            this.ammoInfoCompareComponent.setContent(this.currentWorldObjectConcreteVO,this.toResearchWorldObjectConcreteVO);
         }
         else
         {
            this.ammoInfoCompareComponent.hide();
         }
      }
      
      private function setTextAndPic() : void
      {
         var _loc1_:ShopComponent = this.currentWorldObjectResearchVO.getComponent(ShopComponent.TYPE) as ShopComponent;
         var _loc2_:BaseDefinitionComponent = (this.currentWorldObjectConcreteVO as GalaxyWorldObjectVO).getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
         this.addPicFromVo(this.currentWorldObjectConcreteVO,_loc1_);
         this.fillModuleList(this.currentWorldObjectConcreteVO);
         textFieldManager.saveAndSetText(this.dialog.txt_title,_loc2_.baseID + "_" + (this.currentWorldObjectResearchVO as GalaxyWorldObjectVO).group.toLowerCase() + "_name");
         this.infoComponent.setInfoText(_loc2_.baseID + "_" + this.currentWorldObjectConcreteVO.group.toLowerCase() + "_description");
      }
      
      private function onItemReachedMaxResearchLevel() : void
      {
         this.dialog.btn_build.enableButton = false;
         this.dialog.btn_instant.enableButton = false;
         this.dialog.btn_instant.setPlaceHolder();
         this.dialog.btn_build.toolTipText = Constants_XML_Ids.RESEARCH_TT_SLOT_RESEARCH_MAX_STAGE;
         this.dialog.btn_instant.toolTipText = Constants_XML_Ids.RESEARCH_TT_SLOT_RESEARCH_MAX_STAGE;
         this.valueComponent.addCompareValues(this.currentWorldObjectConcreteVO,null);
         this.valueComponent.gainXPValue = 0;
         var _loc1_:LevelComponent = this.currentWorldObjectResearchVO.getComponent(LevelComponent.TYPE) as LevelComponent;
         textFieldManager.saveAndSetText(this.dialog.valueComponent.txt_currentLevel,Constants_XML_Ids.TERMS_TT_STAGE,[_loc1_.level.toString()]);
         if(this.ammoInfoCompareComponent.hasAmmo(this.currentWorldObjectConcreteVO))
         {
            this.ammoInfoCompareComponent.show();
            this.ammoInfoCompareComponent.setContent(this.currentWorldObjectConcreteVO,null);
         }
         else
         {
            this.ammoInfoCompareComponent.hide();
         }
      }
      
      private function onFirstItemNotReserached() : void
      {
         this.toResearchWorldObjectVO = this.currentWorldObjectResearchVO;
         var _loc1_:ResearchComponent = this.toResearchWorldObjectVO.getComponent(ResearchComponent.TYPE) as ResearchComponent;
         this.toResearchWorldObjectConcreteVO = GalaxyModel.worldObjectData.createVObyWOD(_loc1_.unlocksWodID) as GalaxyWorldObjectVO;
         this.requirementComponent.addValues(this.toResearchWorldObjectVO);
         this.resourceComponent.addValues(this.toResearchWorldObjectVO);
         this.valueComponent.addCompareValues(this.toResearchWorldObjectConcreteVO,null);
         var _loc2_:XPComponent = this.toResearchWorldObjectVO.getComponent(XPComponent.TYPE) as XPComponent;
         this.valueComponent.gainXPValue = _loc2_.xp;
         var _loc3_:BuildComponent = this.toResearchWorldObjectVO.getComponent(BuildComponent.TYPE) as BuildComponent;
         this.setResearchTimeAndInstantCost(_loc3_);
         if(this.ammoInfoCompareComponent.hasAmmo(this.currentWorldObjectConcreteVO))
         {
            this.ammoInfoCompareComponent.show();
            this.ammoInfoCompareComponent.setContent(this.toResearchWorldObjectConcreteVO,null);
         }
         else
         {
            this.ammoInfoCompareComponent.hide();
         }
      }
      
      private function enableButtons() : void
      {
         this.dialog.btn_build.enableButton = true;
         this.dialog.btn_instant.enableButton = true;
         this.dialog.btn_build.toolTipText = Constants_XML_Ids.RESEARCH_TT_RESEARCH;
         this.dialog.btn_instant.toolTipText = Constants_XML_Ids.TERMS_TT_PREMIUM_COMPLETE;
      }
      
      private function setResearchTimeAndInstantCost(param1:BuildComponent) : void
      {
         var _loc2_:Number = this.calcTime(param1);
         var _loc3_:Number = SharedBalancing.calcPremiumForTimeInSeconds(_loc2_,GalaxyModel.userData.userXP);
         this.premiumButton.premiumCosts = _loc3_;
         var _loc4_:String = TimeStringHelper.getShortTimeString(_loc2_ * Constants_Time.SEC2MILLISEC,TimeStringHelper.HOURS_MINUTES_SECONDS_FORMAT);
         _loc4_ = GalaxyModel.languageData.getTextById(Constants_XML_Ids.RESEARCH_TT_RESEARCH) + ": " + _loc4_;
         textFieldManager.setText(this.dialog.btn_build.textField,_loc4_);
      }
      
      private function get hasItemReachedMaxResearchLevel() : Boolean
      {
         var _loc1_:UpgradeComponent = this.currentWorldObjectResearchVO.getComponent(UpgradeComponent.TYPE) as UpgradeComponent;
         return !_loc1_.isUpgradable;
      }
      
      private function calcTime(param1:BuildComponent) : Number
      {
         var _loc2_:Number = NaN;
         var _loc3_:AllianceEffectVO = GalaxyModel.ownAllianceData.getEffectByType(Constants_Alliance.EFFECT_TIME_BONUS_RESEARCH);
         if(_loc3_)
         {
            _loc2_ = param1.buildDurationFromXml - Math.round(_loc3_.value / 100 * param1.buildDurationFromXml);
         }
         else
         {
            _loc2_ = param1.buildDurationFromXml;
         }
         return _loc2_;
      }
      
      private function basicInit() : void
      {
         if(GalaxyModel.tutorialData.active)
         {
            if(GalaxyModel.tutorialData.currentStep.toCreateElementWodId == this.dialogProperties.vo.wodId)
            {
               layoutManager.tutorialLayoutElementsManager.addTutorialArrow(this.dialog.btn_build,TutorialArrowMirrowEnum.DontUse,TutorialArrowFlipEnum.DontUse,-40,-10,TutorialArrowUseBoundsEnum.DontUse);
               layoutManager.tutorialLayoutElementsManager.spotOnElement(this.dialog.btn_build,1.2);
            }
            this.dialog.btn_instant.enableButton = false;
            this.dialog.btn_instant.toolTipText = Constants_XML_Ids.TUTORIAL_TT_REQUIRED_PROGRESS;
            this.dialog.btn_close.enableButton = false;
            this.dialog.btn_close.toolTipText = Constants_XML_Ids.TUTORIAL_TT_FOLLOW_INSTRUCTIONS;
         }
         else
         {
            this.dialog.btn_close.enableButton = true;
            this.dialog.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
         }
      }
      
      private function addPicFromVo(param1:GalaxyWorldObjectVO, param2:ShopComponent) : void
      {
         var _loc3_:BuildingStringComponent = null;
         var _loc4_:* = null;
         switch(param2.shopCategory)
         {
            case Constants_Basic.BUILDING_CATEGORY_DEFENSE:
            case Constants_Basic.BUILDING_CATEGORY_BOOSTER:
               _loc3_ = param1.getComponent(StringComponent.TYPE) as BuildingStringComponent;
               WodPicHelper.addWodPicWithClassName(_loc3_.getPreviewClipClassName,this.dialog.assetHolder);
               break;
            case Constants_Basic.UNIT_CATEGORY_UNIT:
               _loc4_ = param1.name + "_" + param1.type + "_Preview";
               WodPicHelper.addWodPicWithClassName(_loc4_,this.dialog.assetHolder,200,200);
         }
      }
      
      private function fillModuleList(param1:GalaxyWorldObjectVO) : void
      {
         var _loc3_:BaseDefinitionComponent = null;
         var _loc2_:ModulesComponent = param1.getComponent(ModulesComponent.TYPE) as ModulesComponent;
         if(_loc2_)
         {
            _loc3_ = param1.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
            this.fillModules(_loc3_.baseID);
         }
         else
         {
            this.moduleList.hide();
         }
      }
      
      private function fillModules(param1:int) : void
      {
         this.moduleList.show();
         this.moduleList.changeBaseId(param1);
         this.moduleList.fillItemsByGroup();
      }
      
      private function checkResources(param1:UseInstantEnum) : void
      {
         var _loc8_:GalaxyUseAdditionalPremiumDialogProperties = null;
         var _loc2_:ShopComponent = this.toResearchWorldObjectVO.getComponent(ShopComponent.TYPE) as ShopComponent;
         var _loc3_:BuildComponent = this.toResearchWorldObjectVO.getComponent(BuildComponent.TYPE) as BuildComponent;
         var _loc4_:Number = this.calcTime(_loc3_);
         var _loc5_:Number = GalaxyModel.costsData.getFinalCostsPremium(SharedBalancing.calcPremiumForTimeInSeconds(_loc4_,GalaxyModel.userData.userXP));
         if(param1.bool == true && GalaxyModel.userData.premium < _loc5_)
         {
            layoutManager.showDialog(GalaxyNotEnoughPremiumDialog.NAME,new GalaxyStandardYesNoDialogProperties(Constants_XML_Ids.WARNING_TITLE_NOT_ENOUGH_PREMIUM,Constants_XML_Ids.WARNING_COPY_NOT_ENOUGH_PREMIUM,controller.onClickMoreMoney,null,null,GenericTextIds.BUTTON_OKAY,GenericTextIds.BUTTON_NO));
            return;
         }
         var _loc6_:BuildComponent = this.toResearchWorldObjectVO.getComponent(BuildComponent.TYPE) as BuildComponent;
         var _loc7_:Number = GalaxyModel.costsData.getFinalCostsPremium(SharedBalancing.calcPremiumForTimeInSeconds(_loc6_.buildDurationFromXml,GalaxyModel.userData.userXP));
         if(!GalaxyModel.stationData.stationResource.playerHasEnoughRessourcesToBuy(_loc2_))
         {
            _loc8_ = new GalaxyUseAdditionalPremiumDialogProperties();
            _loc8_.shopComponent = _loc2_;
            _loc8_.instant = param1;
            _loc8_.useAdditionalPremium = UseAdditionalPremiumEnum.Use;
            _loc8_.functionConfirm = this.onStartResearch;
            _loc8_.basePremium = _loc7_;
            layoutManager.showDialog(GalaxyNotEnoughResourcesDialog.NAME,_loc8_);
            return;
         }
         this.onStartResearch(UseAdditionalPremiumEnum.DontUse,param1);
      }
      
      private function onStartResearch(param1:UseAdditionalPremiumEnum, param2:UseInstantEnum) : void
      {
         var _loc3_:Object = {
            "WID":this.toResearchWorldObjectVO.wodId,
            "I":param2.bool,
            "UAP":param1.bool
         };
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SStartResearchVO(_loc3_));
         this.hide();
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         if(param1.target is BasicButton && !(param1.target as BasicButton).enabled)
         {
            return;
         }
         switch(param1.target)
         {
            case this.dialog.btn_close:
               layoutManager.showPanel(GalaxyResearchPanel.NAME);
               this.hide();
               break;
            case this.dialog.btn_build:
               this.checkResources(UseInstantEnum.DontUse);
               break;
            case this.dialog.btn_instant:
               this.checkForFastComplete();
               break;
            case this.dialog.btn_help:
               if(this.currentWorldObjectResearchVO.type == GalaxyWorldObjectCreator.TYPE_UNIT)
               {
                  showSimpleHelpDialog(GalaxyUnitInfoDialog.NAME,this.currentWorldObjectResearchVO.group);
               }
               else
               {
                  showSimpleHelpDialog(GalaxyBuildingInfoDialog.NAME,this.currentWorldObjectResearchVO.type);
               }
         }
      }
      
      private function checkForFastComplete() : void
      {
         if(GalaxyModel.researchData.inProgressWodId == this.toResearchWorldObjectVO.wodId)
         {
            GalaxyModel.smartfoxClient.sendCommandVO(new C2SFastCompleteResearchVO());
            this.hide();
         }
         else
         {
            this.checkResources(UseInstantEnum.Use);
         }
      }
      
      private function onResearchProgress() : void
      {
         var _loc1_:Number = NaN;
         if(Boolean(this.toResearchWorldObjectVO) && GalaxyModel.researchData.inProgressWodId == this.toResearchWorldObjectVO.wodId)
         {
            _loc1_ = SharedBalancing.calcPremiumForTimeInSeconds(GalaxyModel.researchData.progressTimeLeftInSeconds,GalaxyModel.userData.userXP);
            this.premiumButton.premiumCosts = _loc1_;
         }
      }
      
      private function onResearchComplete() : void
      {
         this.dialog.btn_build.enableButton = false;
         this.dialog.btn_instant.enableButton = false;
         layoutManager.showPanel(GalaxyResearchPanel.NAME);
         this.hide();
      }
      
      protected function get dialogProperties() : GalaxyWorldObjectDialogProperties
      {
         return properties as GalaxyWorldObjectDialogProperties;
      }
      
      protected function get dialog() : GalaxyStartResearch
      {
         return disp as GalaxyStartResearch;
      }
   }
}

