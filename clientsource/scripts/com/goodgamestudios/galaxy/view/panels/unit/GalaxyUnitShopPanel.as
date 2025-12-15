package com.goodgamestudios.galaxy.view.panels.unit
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_Alliance;
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.constants.Constants_Time;
   import com.goodgamestudios.galaxy.constants.Constants_Tutorial;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.enums.bools.UseAdditionalPremiumEnum;
   import com.goodgamestudios.galaxy.constants.enums.bools.UseInstantEnum;
   import com.goodgamestudios.galaxy.constants.shared.SharedBalancing;
   import com.goodgamestudios.galaxy.controller.commandVO.constructionlist.C2SShowUnitConstructionListVO;
   import com.goodgamestudios.galaxy.controller.commandVO.unit.C2SShowAllUnitsVO;
   import com.goodgamestudios.galaxy.controller.commandVO.unit.C2SStartUnitConstructionVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.PremiumButtonModel;
   import com.goodgamestudios.galaxy.model.components.alliance.vo.AllianceEffectVO;
   import com.goodgamestudios.galaxy.model.components.tutorial.steps.RecruitCorvetteUnitStep;
   import com.goodgamestudios.galaxy.view.components.GalaxyWorldObjectInfoComponent;
   import com.goodgamestudios.galaxy.view.components.amount.GalaxyWOSelectAmountComponent;
   import com.goodgamestudios.galaxy.view.components.buildlist.BasicBuildListComponent;
   import com.goodgamestudios.galaxy.view.components.wovalue.GalaxyWOValueComponent;
   import com.goodgamestudios.galaxy.view.components.wovalue.GalaxyWOValueRequierementsComponent;
   import com.goodgamestudios.galaxy.view.components.wovalue.GalaxyWOValueResourceComponent;
   import com.goodgamestudios.galaxy.view.dialogs.notenough.GalaxyNotEnoughPremiumDialog;
   import com.goodgamestudios.galaxy.view.dialogs.notenough.GalaxyNotEnoughResourcesDialog;
   import com.goodgamestudios.galaxy.view.dialogs.properties.GalaxyUseAdditionalPremiumDialogProperties;
   import com.goodgamestudios.galaxy.view.dialogs.standard.GalaxyStandardOkDialog;
   import com.goodgamestudios.galaxy.view.dialogs.standard.properties.GalaxyStandardOkDialogProperties;
   import com.goodgamestudios.galaxy.view.dialogs.standard.properties.GalaxyStandardYesNoDialogProperties;
   import com.goodgamestudios.galaxy.view.helper.WodPicHelper;
   import com.goodgamestudios.galaxy.view.panels.GalaxyPanel;
   import com.goodgamestudios.galaxy.view.panels.IGalaxyConflictingPanel;
   import com.goodgamestudios.galaxy.view.panels.unit.list.GalaxyUnitShopWOListComponent;
   import com.goodgamestudios.galaxy.view.tutorial.GalaxyTutorialGuidePanel;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.BaseDefinitionComponent;
   import com.goodgamestudios.galaxy.world.vo.component.BuildComponent;
   import com.goodgamestudios.galaxy.world.vo.component.LevelComponent;
   import com.goodgamestudios.galaxy.world.vo.component.ShopComponent;
   import com.goodgamestudios.galaxy.world.vo.component.SizeComponent;
   import com.goodgamestudios.stringhelper.TimeStringHelper;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class GalaxyUnitShopPanel extends GalaxyPanel implements IGalaxyConflictingPanel
   {
      
      public static const NAME:String = "GalaxyUnitShopPanel";
      
      private var currentCategory:String;
      
      private var shopList:GalaxyUnitShopWOListComponent;
      
      private var selectAmountComponent:GalaxyWOSelectAmountComponent;
      
      private var requierementsComponent:GalaxyWOValueRequierementsComponent;
      
      private var resourceComponent:GalaxyWOValueResourceComponent;
      
      private var valueComponent:GalaxyWOValueComponent;
      
      private var selectedUnitVO:GalaxyWorldObjectVO;
      
      private var amount:int;
      
      private var _unitShopConstructionListComponent:GalaxyUnitShopConstructionListComponent;
      
      private var infoComponent:GalaxyWorldObjectInfoComponent;
      
      private var premiumButton:PremiumButtonModel;
      
      public function GalaxyUnitShopPanel(param1:Sprite)
      {
         super(param1);
         index = PANEL_INDEX_UNIT_SHOP;
         this.shopList = new GalaxyUnitShopWOListComponent(this.panel.unitShopList);
         this.selectAmountComponent = new GalaxyWOSelectAmountComponent(this.panel.selectAmountComponent);
         this.resourceComponent = new GalaxyWOValueResourceComponent(this.panel.resourceComponent);
         this.requierementsComponent = new GalaxyWOValueRequierementsComponent(this.panel.requierementsComponent);
         this.valueComponent = new GalaxyWOValueComponent(this.panel.valueComponent);
         this._unitShopConstructionListComponent = new GalaxyUnitShopConstructionListComponent(this.panel.mc_content,BasicBuildListComponent.ALIGN_HORIZONTAL);
         this.infoComponent = new GalaxyWorldObjectInfoComponent(this.panel);
         this.infoComponent.scaleWidth = 222;
         this.infoComponent.scaleHeight = 194;
      }
      
      override protected function init() : void
      {
         super.init();
         textFieldManager.saveAndSetText(this.panel.txt_inprogess,Constants_XML_Ids.UNITMENU_COPY_SLOT_FIRST);
         textFieldManager.saveAndSetText(this.panel.txt_waiting,Constants_XML_Ids.UNITMENU_COPY_SLOT_STACK);
         this.panel.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
         this.panel.btn_help.toolTipText = GenericTextIds.COMMON_HELP;
         this.premiumButton = new PremiumButtonModel(this.panel.btn_instant);
         loadBackGround(NAME);
      }
      
      override public function show() : void
      {
         super.show();
         this.setTexts();
         this.shopList.show();
         this.valueComponent.show();
         this.requierementsComponent.show();
         this.selectAmountComponent.show();
         this.selectAmountComponent.unlocked();
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SShowAllUnitsVO(GalaxyModel.stationData.stationID));
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SShowUnitConstructionListVO());
         layoutManager.lockScreens();
         this.infoComponent.show();
         this.initButtons();
         if(GalaxyModel.tutorialData.active && GalaxyModel.tutorialData.currentStep is RecruitCorvetteUnitStep)
         {
            GalaxyModel.tutorialData.currentStep.processUserInteraction(this.show);
         }
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         GalaxyModel.constructedUnitsData.changeConstructedUnitsSignal.add(this.onResearchData);
         GalaxyModel.unitConstructionList.changeUnitConstructionListSignal.add(this.onUnitConstructionChanged);
         this.shopList.fillUnitSignal.add(this.fillUnit);
         this.selectAmountComponent.changeAmountSignal.add(this.onAmountChange);
      }
      
      override public function hide() : void
      {
         super.hide();
         this.shopList.hide();
         this.requierementsComponent.hide();
         this.valueComponent.hide();
         this.selectAmountComponent.hide();
         this.selectedUnitVO = null;
         layoutManager.unlockScreens();
         this.infoComponent.hide();
         if(GalaxyModel.tutorialData.active)
         {
            layoutManager.tutorialLayoutElementsManager.removeTutorialArrow();
            GalaxyModel.tutorialData.currentStep.processUserInteraction(this.hide);
         }
      }
      
      override public function removeEventsOnHide() : void
      {
         super.removeEventsOnHide();
         GalaxyModel.constructedUnitsData.changeConstructedUnitsSignal.remove(this.onResearchData);
         GalaxyModel.unitConstructionList.changeUnitConstructionListSignal.remove(this.onUnitConstructionChanged);
         this.shopList.fillUnitSignal.remove(this.fillUnit);
         this.selectAmountComponent.changeAmountSignal.remove(this.onAmountChange);
      }
      
      override public function destroy() : void
      {
         this.premiumButton.destroy();
         super.destroy();
      }
      
      private function initButtons() : void
      {
         this.panel.btn_build.toolTipText = Constants_XML_Ids.UNITMENU_TT_UNIT_CONSTRUCT;
         textFieldManager.saveAndSetText(this.panel.btn_instant.textField,Constants_XML_Ids.BUTTON_PREMIUM_BUY);
         this.panel.btn_close.enableButton = true;
      }
      
      public function onUnitConstructionChanged() : void
      {
         this._unitShopConstructionListComponent.fillItems(GalaxyModel.unitConstructionList);
         this.fillUnit(0);
         this.updateAmountComponent();
      }
      
      private function onResearchData() : void
      {
         this.changeCategory(Constants_Basic.UNIT_CATEGORY_UNIT);
         this.shopList.fillItemsByGroup();
         this.fillUnit(0);
         this.updateAmountComponent();
      }
      
      private function fillUnit(param1:int) : void
      {
         var _loc3_:BaseDefinitionComponent = null;
         var _loc4_:LevelComponent = null;
         var _loc5_:* = null;
         this.panel.assetHolder.clear();
         var _loc2_:Vector.<GalaxyWorldObjectVO> = this.shopList.getFilteredShopList();
         if(_loc2_.length > 0)
         {
            this.selectedUnitVO = _loc2_[param1] as GalaxyWorldObjectVO;
            _loc3_ = this.selectedUnitVO.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
            textFieldManager.saveAndSetText(this.panel.txt_type,_loc3_.baseID + Constants_XML_Ids.UNIT_NAME);
            this.infoComponent.setInfoText(_loc3_.baseID + Constants_XML_Ids.UNIT_DESCRIPTION);
            _loc4_ = this.selectedUnitVO.getComponent(LevelComponent.TYPE) as LevelComponent;
            textFieldManager.saveAndSetText(this.panel.txt_level,Constants_XML_Ids.TERMS_TT_STAGE,[String(_loc4_.level)]);
            this.valueComponent = new GalaxyWOValueComponent(this.panel.valueComponent);
            this.valueComponent.addValues(this.selectedUnitVO);
            this.resourceComponent = new GalaxyWOValueResourceComponent(this.panel.resourceComponent);
            this.resourceComponent.addValues(this.selectedUnitVO);
            textFieldManager.saveAndSetText(this.panel.txt_inPossession,GalaxyModel.languageData.getTextById(Constants_XML_Ids.UNITMENU_COPY_UNIT_PROPERTY,[GalaxyModel.constructedUnitsData.getAmountByWodID(this.selectedUnitVO.wodId)]));
            _loc5_ = this.selectedUnitVO.name + "_" + this.selectedUnitVO.type + "_Preview";
            WodPicHelper.addWodPicWithClassName(_loc5_,this.panel.assetHolder);
            this.shopList.selectItem(this.selectedUnitVO);
         }
         this.updateAmountComponent();
      }
      
      private function changeCategory(param1:String) : void
      {
         if(this.currentCategory == param1)
         {
            return;
         }
         this.currentCategory = param1;
         this.shopList.changeCategory(param1);
      }
      
      private function onStartConstruction(param1:UseInstantEnum) : void
      {
         var _loc3_:GalaxyUseAdditionalPremiumDialogProperties = null;
         if(!this.selectedUnitVO)
         {
            return;
         }
         var _loc2_:ShopComponent = this.selectedUnitVO.getComponent(ShopComponent.TYPE) as ShopComponent;
         if(Math.ceil(_loc2_.modifiedCostPremium) * this.amount > GalaxyModel.userData.premium)
         {
            this.showPremiumDialog();
            return;
         }
         if(!GalaxyModel.stationData.stationResource.playerHasEnoughRessourcesToBuy(_loc2_,this.amount))
         {
            _loc3_ = new GalaxyUseAdditionalPremiumDialogProperties();
            _loc3_.shopComponent = _loc2_;
            _loc3_.instant = param1;
            _loc3_.useAdditionalPremium = UseAdditionalPremiumEnum.Use;
            _loc3_.functionConfirm = this.onConstructCommand;
            _loc3_.basePremium = GalaxyModel.costsData.getFinalCostsPremium(SharedBalancing.calcPremiumForTimeInSeconds(this.calcTotalTime(this.amount),GalaxyModel.userData.userXP));
            _loc3_.amount = this.amount;
            layoutManager.showDialog(GalaxyNotEnoughResourcesDialog.NAME,_loc3_);
            return;
         }
         if(!param1 && !GalaxyModel.unitConstructionList.hasFreeSlots)
         {
            layoutManager.showDialog(GalaxyStandardOkDialog.NAME,new GalaxyStandardOkDialogProperties(Constants_XML_Ids.ALERT_TITLE_UNIT_CONSTRUCTIONSLOT,Constants_XML_Ids.ALERT_COPY_UNIT_CONSTRUCTIONSLOT));
            return;
         }
         this.onConstructCommand(UseAdditionalPremiumEnum.DontUse,param1);
         this.panel.btn_instant.enableButton = false;
         this.panel.btn_build.enableButton = false;
      }
      
      private function showPremiumDialog() : void
      {
         layoutManager.showDialog(GalaxyNotEnoughPremiumDialog.NAME,new GalaxyStandardYesNoDialogProperties(Constants_XML_Ids.WARNING_TITLE_NOT_ENOUGH_PREMIUM,Constants_XML_Ids.WARNING_COPY_NOT_ENOUGH_PREMIUM,controller.onClickMoreMoney,null,null,GenericTextIds.BUTTON_OKAY,GenericTextIds.BUTTON_NO));
      }
      
      private function onConstructCommand(param1:UseAdditionalPremiumEnum, param2:UseInstantEnum) : void
      {
         if(GalaxyModel.tutorialData.active)
         {
            this.panel.btn_build.enableButton = false;
         }
         var _loc3_:Object = {
            "WID":this.selectedUnitVO.wodId,
            "I":param2.bool,
            "UAP":param1.bool,
            "A":this.amount
         };
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SStartUnitConstructionVO(_loc3_));
      }
      
      private function updateAmountComponent() : void
      {
         if(!this.selectedUnitVO)
         {
            return;
         }
         var _loc1_:SizeComponent = this.selectedUnitVO.getComponent(SizeComponent.TYPE) as SizeComponent;
         var _loc2_:int = Math.max(0,Math.floor((GalaxyModel.stationData.stationResource.unitStorage - GalaxyModel.constructedUnitsData.sizeOfAllUnits - GalaxyModel.unitConstructionList.unitSizeInConstruction) / _loc1_.size));
         var _loc3_:int = GalaxyModel.stationData.stationResource.concurrentUnitProduction;
         var _loc4_:Number = Math.min(_loc2_,_loc3_);
         this.initButtons();
         this.panel.btn_build.enableButton = true;
         this.panel.btn_instant.enableButton = true;
         this.panel.btn_instant.toolTipText = Constants_XML_Ids.TERMS_TT_PREMIUM_BUY;
         this.selectAmountComponent.unlocked();
         switch(_loc4_)
         {
            case _loc3_:
               this.selectAmountComponent.setButtonText(Constants_XML_Ids.UNITMENU_TT_REQUIRED_STORAGE_SLOT);
               if(_loc3_ == 0)
               {
                  this.selectAmountComponent.lock();
                  this.panel.btn_build.enableButton = false;
                  this.panel.btn_build.toolTipText = Constants_XML_Ids.UNITMENU_TT_REQUIRED_STORAGE_SLOT;
               }
               break;
            case _loc2_:
               this.selectAmountComponent.setButtonText(Constants_XML_Ids.UNITMENU_TT_REQUIRED_STORAGE_UNIT);
               if(_loc2_ == 0)
               {
                  this.selectAmountComponent.lock();
                  this.panel.btn_build.enableButton = false;
                  this.panel.btn_build.toolTipText = Constants_XML_Ids.UNITMENU_TT_REQUIRED_STORAGE_UNIT;
                  this.panel.btn_instant.enableButton = false;
                  this.panel.btn_instant.toolTipText = Constants_XML_Ids.UNITMENU_TT_REQUIRED_STORAGE_UNIT;
               }
         }
         var _loc5_:int = 1;
         if(!GalaxyModel.researchData.isItemResearched(Constants_Basic.UNIT_CATEGORY_UNIT,this.selectedUnitVO.wodId))
         {
            this.panel.btn_build.enableButton = this.panel.btn_instant.enableButton = false;
         }
         if(_loc4_ == 0)
         {
            _loc4_ = 1;
         }
         this.selectAmountComponent.setValues(_loc5_,_loc4_);
      }
      
      private function onAmountChange(param1:int) : void
      {
         this.amount = param1;
         if(!this.selectedUnitVO)
         {
            return;
         }
         this.resourceComponent.addValues(this.selectedUnitVO,param1);
         this.requierementsComponent.addValues(this.selectedUnitVO,param1);
         this.premiumButton.premiumCosts = SharedBalancing.calcPremiumForTimeInSeconds(this.calcTotalTime(param1),GalaxyModel.userData.userXP);
         if(GalaxyModel.tutorialData.active)
         {
            this.panel.btn_instant.enableButton = false;
            this.panel.btn_instant.toolTipText = Constants_XML_Ids.TUTORIAL_TT_REQUIRED_PROGRESS;
            this.panel.btn_build.enableButton = false;
            if(GalaxyModel.unitConstructionList.hasFreeSlots)
            {
               if(param1 == Constants_Tutorial.TOCREATEUNITS)
               {
                  this.onSelectTutorialUnits();
                  this.panel.btn_build.enableButton = true;
               }
               else
               {
                  GalaxyModel.tutorialData.currentStep.processUserInteraction(this.show);
               }
            }
            else
            {
               layoutManager.tutorialLayoutElementsManager.removeTutorialArrow();
               layoutManager.hidePanel(GalaxyTutorialGuidePanel.NAME);
            }
         }
         var _loc2_:BuildComponent = this.selectedUnitVO.getComponent(BuildComponent.TYPE) as BuildComponent;
         var _loc3_:String = TimeStringHelper.getShortTimeString(this.calcTotalTime(param1) * Constants_Time.SEC2MILLISEC,TimeStringHelper.HOURS_MINUTES_SECONDS_FORMAT);
         textFieldManager.saveAndSetText(this.panel.btn_build.textField,Constants_XML_Ids.BUTTON_UNIT_CONSTRUCT,[_loc3_]);
      }
      
      private function calcTotalTime(param1:int) : int
      {
         var _loc2_:Number = NaN;
         var _loc3_:BuildComponent = this.selectedUnitVO.getComponent(BuildComponent.TYPE) as BuildComponent;
         var _loc4_:AllianceEffectVO = GalaxyModel.ownAllianceData.getEffectByType(Constants_Alliance.EFFECT_TIME_BONUS_UNIT_PRODUCTION);
         if(_loc4_)
         {
            _loc2_ = (_loc3_.buildDurationFromXml - Math.round(_loc4_.value / 100 * _loc3_.buildDurationFromXml)) * param1;
         }
         else
         {
            _loc2_ = _loc3_.buildDurationFromXml * param1;
         }
         return _loc2_;
      }
      
      public function onSelectTutorialUnits() : void
      {
         GalaxyModel.tutorialData.currentStep.processUserInteraction(this.onSelectTutorialUnits);
      }
      
      private function setTexts() : void
      {
         textFieldManager.saveAndSetText(this.panel.txt_title,Constants_XML_Ids.UNITMENU_TITLE_UNIT_CONSTRUCTION);
         textFieldManager.saveAndSetText(this.panel.txt_inprogess,Constants_XML_Ids.UNITMENU_COPY_SLOT_FIRST);
         textFieldManager.saveAndSetText(this.panel.txt_waiting,Constants_XML_Ids.UNITMENU_COPY_SLOT_STACK);
         this.panel.unitShopList.mc_stepper.btn_rightArrow.toolTipText = GenericTextIds.REGISTER_BTN_NEXT;
         this.panel.unitShopList.mc_stepper.btn_leftArrow.toolTipText = GenericTextIds.BUTTON_GOBACK;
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
            case this.panel.btn_close:
               this.hide();
               break;
            case this.panel.btn_build:
               this.onStartConstruction(UseInstantEnum.DontUse);
               break;
            case this.panel.btn_instant:
               this.onStartConstruction(UseInstantEnum.Use);
               break;
            case this.panel.btn_help:
               showSimpleHelpDialog(NAME);
         }
      }
      
      override public function updatePosition() : void
      {
         if(Boolean(disp) && Boolean(disp.stage))
         {
            super.updatePosition();
            disp.y = disp.stage.stageHeight * 0.5;
            disp.x = disp.stage.stageWidth * 0.5;
         }
      }
      
      public function get blockRingMenu() : Boolean
      {
         return true;
      }
      
      public function get unitShopConstructionListComponent() : GalaxyUnitShopConstructionListComponent
      {
         return this._unitShopConstructionListComponent;
      }
      
      public function get panel() : GalaxyUnitShop
      {
         return disp as GalaxyUnitShop;
      }
   }
}

