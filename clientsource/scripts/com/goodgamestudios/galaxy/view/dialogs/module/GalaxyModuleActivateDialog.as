package com.goodgamestudios.galaxy.view.dialogs.module
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.basic.view.BasicCustomCursor;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.enums.bools.UseAdditionalPremiumEnum;
   import com.goodgamestudios.galaxy.constants.enums.bools.UseInstantEnum;
   import com.goodgamestudios.galaxy.controller.GalaxyWorldObjectVOSweeper;
   import com.goodgamestudios.galaxy.controller.commandVO.module.C2SBuyModuleVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.GalaxyDialogHandler;
   import com.goodgamestudios.galaxy.model.components.PremiumButtonModel;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyWodData;
   import com.goodgamestudios.galaxy.model.components.tooltip.GalaxyTooltipVO;
   import com.goodgamestudios.galaxy.model.components.wovalues.GalaxyWOValueVO;
   import com.goodgamestudios.galaxy.view.components.wovalue.GalaxyWOValueResourceComponent;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyDialog;
   import com.goodgamestudios.galaxy.view.dialogs.notenough.GalaxyNotEnoughPremiumDialog;
   import com.goodgamestudios.galaxy.view.dialogs.notenough.GalaxyNotEnoughResourcesDialog;
   import com.goodgamestudios.galaxy.view.dialogs.properties.GalaxyActivateModulDialogProperties;
   import com.goodgamestudios.galaxy.view.dialogs.properties.GalaxyUseAdditionalPremiumDialogProperties;
   import com.goodgamestudios.galaxy.view.dialogs.standard.properties.GalaxyStandardYesNoDialogProperties;
   import com.goodgamestudios.galaxy.view.tooltips.GalaxyDynamicElementTooltip;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementFull;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementHeader;
   import com.goodgamestudios.galaxy.view.tooltips.elements.IDynamicToolTipElement;
   import com.goodgamestudios.galaxy.view.tooltips.properties.GalaxyDynamicElementTooltipProperties;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.BaseDefinitionComponent;
   import com.goodgamestudios.galaxy.world.vo.component.HealthComponent;
   import com.goodgamestudios.galaxy.world.vo.component.ShopComponent;
   import com.goodgamestudios.galaxy.world.vo.component.SpecialAbilityComponent;
   import com.goodgamestudios.galaxy.world.vo.component.SpeedComponent;
   import com.goodgamestudios.galaxy.world.vo.component.WeaponComponent;
   import com.goodgamestudios.galaxy.world.vo.component.boostcomponent.BoostComponent;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.StringComponent;
   import com.goodgamestudios.textfield.textfield.vo.TextVO;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class GalaxyModuleActivateDialog extends GalaxyDialog
   {
      
      public static const NAME:String = "GalaxyModuleActivateDialog";
      
      private var resourceComponent:GalaxyWOValueResourceComponent;
      
      private var moduleToActivateVO:GalaxyWorldObjectVO;
      
      private var elementVO:GalaxyWorldObjectVO;
      
      private var premiumButton:PremiumButtonModel;
      
      public function GalaxyModuleActivateDialog(param1:Sprite)
      {
         super(param1);
         this.resourceComponent = new GalaxyWOValueResourceComponent(this.dialog.resourceComponent,3);
         this.dialog.moduleItem.mouseChildren = false;
      }
      
      override protected function init() : void
      {
         super.init();
         this.dialog.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
         this.dialog.btn_help.toolTipText = GenericTextIds.COMMON_HELP;
         this.premiumButton = new PremiumButtonModel(this.dialog.btn_premium);
      }
      
      override protected function applyProperties() : void
      {
         super.applyProperties();
         this.moduleToActivateVO = GalaxyModel.worldObjectData.createVObyWodIdAndNode(GalaxyWodData.MODULES,this.dialogProperties.moduleWodId) as GalaxyWorldObjectVO;
         GalaxyWorldObjectVOSweeper.getInstance().addObject(this.moduleToActivateVO);
         this.elementVO = GalaxyModel.worldObjectData.createVObyWOD(this.dialogProperties.elementWodId) as GalaxyWorldObjectVO;
         GalaxyWorldObjectVOSweeper.getInstance().addObject(this.elementVO);
      }
      
      override public function show() : void
      {
         super.show();
         this.toggleBuyButtons();
         GalaxyDialogHandler.getInstance().blockDialogs = true;
         this.fillDialog();
         this.resourceComponent.show();
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         GalaxyModel.moduleData.changedBoughtModulesSignal.add(this.fillDialog);
         GalaxyModel.costsData.primeOfferStartedSignal.add(this.setModuleInfo);
         GalaxyModel.costsData.primeOfferEndedSignal.add(this.setModuleInfo);
      }
      
      override public function hide() : void
      {
         GalaxyDialogHandler.getInstance().blockDialogs = false;
         this.resourceComponent.hide();
         super.hide();
      }
      
      override public function removeEventsOnHide() : void
      {
         GalaxyModel.moduleData.changedBoughtModulesSignal.remove(this.fillDialog);
         GalaxyModel.costsData.primeOfferStartedSignal.remove(this.setModuleInfo);
         GalaxyModel.costsData.primeOfferEndedSignal.remove(this.setModuleInfo);
         super.removeEventsOnHide();
      }
      
      override public function destroy() : void
      {
         super.destroy();
         this.premiumButton.destroy();
      }
      
      private function toggleBuyButtons() : void
      {
         var _loc1_:ShopComponent = this.moduleToActivateVO.getComponent(ShopComponent.TYPE) as ShopComponent;
         if(_loc1_.isPremiumOnly)
         {
            this.premiumButton.premiumCosts = _loc1_.costPremium;
            this.dialog.btn_premium.visible = true;
            this.dialog.btn_yes.visible = false;
         }
         else
         {
            this.dialog.btn_premium.visible = false;
            this.dialog.btn_yes.visible = true;
            this.dialog.btn_yes.enableButton = GalaxyModel.stationData.stationResource.playerHasEnoughRessourcesToBuy(_loc1_);
         }
      }
      
      private function fillDialog() : void
      {
         textFieldManager.saveAndSetText(this.dialog.btn_yes.textField,Constants_XML_Ids.MODULE_BUTTON_ACTIVATE);
         textFieldManager.saveAndSetText(this.dialog.btn_premium.textField,Constants_XML_Ids.MODULE_BUTTON_ACTIVATE);
         textFieldManager.saveAndSetText(this.dialog.btn_no.textField,GenericTextIds.BUTTON_CANCEL);
         textFieldManager.saveAndSetText(this.dialog.txt_headline,Constants_XML_Ids.MODULE_TITLE_MODULES_ACTIVATE);
         this.dialog.btn_yes.toolTipText = Constants_XML_Ids.MODULE_TT_ACTIVATE;
         this.dialog.btn_premium.toolTipText = Constants_XML_Ids.MODULE_TT_ACTIVATE;
         this.dialog.btn_no.toolTipText = GenericTextIds.BUTTON_CANCEL;
         this.setModuleInfo();
      }
      
      private function setModuleInfo() : void
      {
         var _loc6_:MovieClip = null;
         var _loc1_:StringComponent = this.moduleToActivateVO.getComponent(StringComponent.TYPE) as StringComponent;
         var _loc2_:String = _loc1_.textId + Constants_XML_Ids.MODULE_NAME;
         var _loc3_:String = _loc1_.textId + Constants_XML_Ids.MODULE_SHORT_INFO;
         var _loc4_:GalaxyWOValueVO = GalaxyModel.moduleData.getModuleValues(this.moduleToActivateVO);
         textFieldManager.saveAndSetText(this.dialog.txt_module_title,_loc2_);
         textFieldManager.saveAndSetText(this.dialog.txt_module_info,_loc3_,[_loc4_.value]);
         this.dialog.moduleItem.costLayer.visible = false;
         this.dialog.moduleItem.icon_Lock.visible = false;
         this.dialog.moduleItem.bought.visible = false;
         this.dialog.moduleItem.iconHolder.replaceIcon(_loc4_.icon);
         this.dialog.moduleItem.iconHolder.scaleX = this.dialog.moduleItem.iconHolder.scaleY = 3.6;
         this.dialog.iconHolder.replaceIcon(_loc4_.icon);
         this.dialog.moduleItem.band.visible = true;
         if(this.dialog.iconHolder.getChildAt(0))
         {
            _loc6_ = this.dialog.iconHolder.getChildAt(0) as MovieClip;
            _loc6_.toolTipText = _loc4_.type;
         }
         this.resourceComponent.addValues(this.moduleToActivateVO);
         var _loc5_:SpecialAbilityComponent = this.moduleToActivateVO.getComponent(SpecialAbilityComponent.TYPE) as SpecialAbilityComponent;
         if(_loc5_)
         {
            this.dialog.moduleItem.band.visible = false;
            textFieldManager.registerTextField(this.dialog.moduleItem.txt_value,new TextVO(""));
            textFieldManager.registerTextField(this.dialog.txt_effect,new TextVO(""));
            this.dialog.normalBar.scaleX = 0;
            this.dialog.moduleEffectBar.scaleX = 0;
            return;
         }
         if(_loc4_.isPercentageValue)
         {
            textFieldManager.saveAndSetText(this.dialog.moduleItem.txt_value,Constants_XML_Ids.VALUES_ADD_PERCENT_VALUE,[Math.round(_loc4_.value).toString()]);
         }
         else
         {
            textFieldManager.saveAndSetText(this.dialog.moduleItem.txt_value,Constants_XML_Ids.VALUES_ADD_NUMERIC_VALUE,[Math.round(_loc4_.value).toString()]);
         }
         this.calcModuleEffectBar();
      }
      
      private function calcModuleEffectBar() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc9_:HealthComponent = null;
         var _loc10_:WeaponComponent = null;
         var _loc11_:SpeedComponent = null;
         var _loc12_:BoostComponent = null;
         var _loc4_:BaseDefinitionComponent = this.elementVO.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
         var _loc5_:int = GalaxyModel.worldObjectData.getWodofHighestExpansion(_loc4_.baseID);
         var _loc6_:GalaxyWorldObjectVO = GalaxyModel.worldObjectData.createVObyWOD(_loc5_) as GalaxyWorldObjectVO;
         GalaxyWorldObjectVOSweeper.getInstance().addObject(_loc6_);
         var _loc7_:Vector.<GalaxyWorldObjectVO> = GalaxyModel.moduleData.findModulesForBaseId(_loc4_.baseID);
         var _loc8_:Vector.<GalaxyWorldObjectVO> = GalaxyModel.moduleData.getBoughtModulesForAObject(this.elementVO);
         _loc9_ = this.moduleToActivateVO.getComponent(HealthComponent.TYPE) as HealthComponent;
         if((Boolean(_loc9_)) && _loc9_.maxHitpoints > 0)
         {
            _loc3_ = _loc9_.maxHitpoints;
            _loc1_ = this.calcHitPoints(_loc6_,_loc7_);
            _loc2_ = this.calcHitPoints(this.elementVO,_loc8_);
         }
         _loc10_ = this.moduleToActivateVO.getComponent(WeaponComponent.TYPE) as WeaponComponent;
         if((Boolean(_loc10_)) && _loc10_.firerate > 0)
         {
            _loc3_ = _loc10_.firerate;
            _loc1_ = this.calcFireRate(_loc6_,_loc7_);
            _loc2_ = this.calcFireRate(this.elementVO,_loc8_);
         }
         if(Boolean(_loc10_) && _loc10_.moduleDamage > 0)
         {
            _loc3_ = _loc10_.moduleDamage;
            _loc1_ = this.calcDamage(_loc6_,_loc7_);
            _loc2_ = this.calcDamage(this.elementVO,_loc8_);
         }
         _loc11_ = this.moduleToActivateVO.getComponent(SpeedComponent.TYPE) as SpeedComponent;
         if((Boolean(_loc11_)) && _loc11_.speed > 0)
         {
            _loc3_ = _loc11_.speed;
            _loc1_ = this.calcSpeed(_loc6_,_loc7_);
            _loc2_ = this.calcSpeed(this.elementVO,_loc8_);
         }
         _loc12_ = this.moduleToActivateVO.getComponent(BoostComponent.TYPE) as BoostComponent;
         if((Boolean(_loc12_)) && Boolean(_loc12_.boostValue))
         {
            _loc3_ = _loc12_.boostValue;
            _loc1_ = this.calcBoost(_loc6_,_loc7_);
            _loc2_ = this.calcBoost(this.elementVO,_loc8_);
         }
         this.setModuleEffectBar(_loc2_,_loc1_,_loc3_);
      }
      
      private function setModuleEffectBar(param1:int, param2:int, param3:int) : void
      {
         this.dialog.normalBar.scaleX = param1 / param2;
         this.dialog.moduleEffectBar.scaleX = (param1 + param3) / param2;
         var _loc4_:GalaxyWOValueVO = GalaxyModel.moduleData.getModuleValues(this.moduleToActivateVO);
         if(_loc4_.isPercentageValue)
         {
            textFieldManager.saveAndSetText(this.dialog.txt_effect,Constants_XML_Ids.MODULE_COPY_EFFECT_VALUE_PERCENT,[param1,param1 + param3]);
         }
         else
         {
            textFieldManager.saveAndSetText(this.dialog.txt_effect,Constants_XML_Ids.MODULE_COPY_FFECT_VALUE,[param1,param1 + param3]);
         }
      }
      
      private function calcBoost(param1:GalaxyWorldObjectVO, param2:Vector.<GalaxyWorldObjectVO>) : int
      {
         var _loc5_:BoostComponent = null;
         var _loc6_:GalaxyWorldObjectVO = null;
         var _loc3_:BoostComponent = param1.getComponent(BoostComponent.TYPE) as BoostComponent;
         if(!_loc3_)
         {
            return 0;
         }
         var _loc4_:int = _loc3_.boostValue;
         for each(_loc6_ in param2)
         {
            _loc5_ = _loc6_.getComponent(BoostComponent.TYPE) as BoostComponent;
            if((Boolean(_loc5_)) && Boolean(_loc5_.boostValue))
            {
               _loc4_ += _loc5_.boostValue;
            }
         }
         return _loc4_;
      }
      
      private function calcSpeed(param1:GalaxyWorldObjectVO, param2:Vector.<GalaxyWorldObjectVO>) : int
      {
         var _loc5_:SpeedComponent = null;
         var _loc6_:GalaxyWorldObjectVO = null;
         var _loc3_:SpeedComponent = param1.getComponent(SpeedComponent.TYPE) as SpeedComponent;
         var _loc4_:int = _loc3_.speed;
         for each(_loc6_ in param2)
         {
            _loc5_ = _loc6_.getComponent(SpeedComponent.TYPE) as SpeedComponent;
            if((Boolean(_loc5_)) && Boolean(_loc5_.speed))
            {
               _loc4_ += _loc5_.speed;
            }
         }
         return _loc4_;
      }
      
      private function calcFireRate(param1:GalaxyWorldObjectVO, param2:Vector.<GalaxyWorldObjectVO>) : int
      {
         var _loc5_:WeaponComponent = null;
         var _loc6_:GalaxyWorldObjectVO = null;
         var _loc3_:WeaponComponent = param1.getComponent(WeaponComponent.TYPE) as WeaponComponent;
         var _loc4_:int = _loc3_.firerate;
         for each(_loc6_ in param2)
         {
            _loc5_ = _loc6_.getComponent(WeaponComponent.TYPE) as WeaponComponent;
            if((Boolean(_loc5_)) && Boolean(_loc5_.firerate))
            {
               _loc4_ += _loc5_.firerate;
            }
         }
         return _loc4_;
      }
      
      private function calcDamage(param1:GalaxyWorldObjectVO, param2:Vector.<GalaxyWorldObjectVO>) : int
      {
         var _loc5_:WeaponComponent = null;
         var _loc6_:GalaxyWorldObjectVO = null;
         var _loc3_:WeaponComponent = param1.getComponent(WeaponComponent.TYPE) as WeaponComponent;
         var _loc4_:int = _loc3_.moduleDamage;
         for each(_loc6_ in param2)
         {
            _loc5_ = _loc6_.getComponent(WeaponComponent.TYPE) as WeaponComponent;
            if((Boolean(_loc5_)) && Boolean(_loc5_.moduleDamage))
            {
               _loc4_ += _loc5_.moduleDamage;
            }
         }
         return _loc4_;
      }
      
      private function calcHitPoints(param1:GalaxyWorldObjectVO, param2:Vector.<GalaxyWorldObjectVO>) : int
      {
         var _loc5_:HealthComponent = null;
         var _loc6_:GalaxyWorldObjectVO = null;
         var _loc3_:HealthComponent = param1.getComponent(HealthComponent.TYPE) as HealthComponent;
         if(!_loc3_)
         {
            return 0;
         }
         var _loc4_:int = _loc3_.maxHitpoints;
         for each(_loc6_ in param2)
         {
            _loc5_ = _loc6_.getComponent(HealthComponent.TYPE) as HealthComponent;
            if((Boolean(_loc5_)) && Boolean(_loc5_.maxHitpoints))
            {
               _loc4_ += _loc5_.maxHitpoints;
            }
         }
         return _loc4_;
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
            case this.dialog.btn_no:
               this.hide();
               break;
            case this.dialog.btn_yes:
            case this.dialog.btn_premium:
               this.activateModule();
               break;
            case this.dialog.btn_help:
               showSimpleHelpDialog(NAME);
         }
      }
      
      override protected function onMouseOver(param1:MouseEvent) : void
      {
         var _loc2_:StringComponent = null;
         var _loc3_:String = null;
         var _loc4_:String = null;
         var _loc5_:GalaxyWOValueVO = null;
         var _loc6_:GalaxyTooltipVO = null;
         var _loc7_:Vector.<IDynamicToolTipElement> = null;
         super.onMouseOver(param1);
         if(param1.target == this.dialog.moduleItem)
         {
            _loc2_ = this.moduleToActivateVO.getComponent(StringComponent.TYPE) as StringComponent;
            _loc3_ = _loc2_.textId + Constants_XML_Ids.MODULE_NAME;
            _loc4_ = _loc2_.textId + Constants_XML_Ids.MODULE_SHORT_INFO;
            _loc5_ = GalaxyModel.moduleData.getModuleValues(this.moduleToActivateVO);
            _loc6_ = new GalaxyTooltipVO();
            _loc6_.advancedTooltipID = GalaxyDynamicElementTooltip.NAME;
            _loc6_.cursorStyle = BasicCustomCursor.CURSOR_ARROW;
            _loc7_ = new Vector.<IDynamicToolTipElement>();
            _loc7_.push(new DynamicToolTipElementHeader(_loc3_));
            _loc7_.push(new DynamicToolTipElementFull(_loc4_,[String(_loc5_.value)]));
            _loc6_.advancedTooltipProperties = new GalaxyDynamicElementTooltipProperties(_loc7_);
            layoutManager.tooltipManager.showAdvancedTooltip(_loc6_,this.dialog.moduleItem);
         }
      }
      
      override protected function onMouseOut(param1:MouseEvent) : void
      {
         super.onMouseOut(param1);
         layoutManager.tooltipManager.hideAdvancedTooltip();
      }
      
      private function activateModule() : void
      {
         var _loc2_:GalaxyUseAdditionalPremiumDialogProperties = null;
         var _loc1_:ShopComponent = this.moduleToActivateVO.getComponent(ShopComponent.TYPE) as ShopComponent;
         if(GalaxyModel.userData.premium < Math.ceil(_loc1_.modifiedCostPremium))
         {
            layoutManager.showDialog(GalaxyNotEnoughPremiumDialog.NAME,new GalaxyStandardYesNoDialogProperties(Constants_XML_Ids.WARNING_TITLE_NOT_ENOUGH_PREMIUM,Constants_XML_Ids.WARNING_COPY_NOT_ENOUGH_PREMIUM,controller.onClickMoreMoney,null,null,GenericTextIds.BUTTON_YES,GenericTextIds.BUTTON_CLOSE));
            return;
         }
         if(!GalaxyModel.stationData.stationResource.playerHasEnoughRessourcesToBuy(_loc1_))
         {
            _loc2_ = new GalaxyUseAdditionalPremiumDialogProperties();
            _loc2_.shopComponent = _loc1_;
            _loc2_.instant = UseInstantEnum.DontUse;
            _loc2_.useAdditionalPremium = UseAdditionalPremiumEnum.Use;
            _loc2_.functionConfirm = this.onActivate;
            _loc2_.basePremium = 0;
            layoutManager.showDialog(GalaxyNotEnoughResourcesDialog.NAME,_loc2_);
            return;
         }
         this.onActivate(UseAdditionalPremiumEnum.Use,UseInstantEnum.DontUse);
      }
      
      private function onActivate(param1:UseAdditionalPremiumEnum, param2:UseInstantEnum) : void
      {
         var _loc3_:int = this.moduleToActivateVO.wodId;
         var _loc4_:Object = {
            "WID":_loc3_,
            "UAP":param1.bool
         };
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SBuyModuleVO(_loc4_));
      }
      
      protected function get dialogProperties() : GalaxyActivateModulDialogProperties
      {
         return properties as GalaxyActivateModulDialogProperties;
      }
      
      protected function get dialog() : GalaxyModuleActivate
      {
         return disp as GalaxyModuleActivate;
      }
   }
}

