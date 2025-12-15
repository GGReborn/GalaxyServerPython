package com.goodgamestudios.galaxy.view.dialogs.alliance
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.enums.bools.UseAdditionalPremiumEnum;
   import com.goodgamestudios.galaxy.constants.enums.bools.UseInstantEnum;
   import com.goodgamestudios.galaxy.controller.commandVO.alliance.C2SAllianceEffectIncreaseVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.alliance.vo.AllianceEffectVO;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyDialog;
   import com.goodgamestudios.galaxy.view.dialogs.alliance.properties.GalaxyAllianceEqualizeResourcesDialogProperties;
   import com.goodgamestudios.galaxy.view.dialogs.notenough.GalaxyNotEnoughResourcesDialog;
   import com.goodgamestudios.galaxy.view.dialogs.properties.GalaxyUseAdditionalPremiumDialogProperties;
   import com.goodgamestudios.galaxy.world.vo.component.ShopComponent;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class GalaxyAllianceCompensateResourcesForEffectDialog extends GalaxyDialog
   {
      
      public static const NAME:String = "GalaxyAllianceCompensateResourcesForEffectDialog";
      
      public function GalaxyAllianceCompensateResourcesForEffectDialog(param1:Sprite)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         textFieldManager.saveAndSetText(this.dialog.txt_title,Constants_XML_Ids.REQUEST_TITLE_ALLIANCE_FUNDS_NOT_ENOUGH_RESOURCES);
         textFieldManager.saveAndSetText(this.dialog.txt_copy_request,Constants_XML_Ids.REQUEST_COPY_ALLIANCE_FUNDS_NOT_ENOUGH_RESOURCES_REQUEST);
         textFieldManager.saveAndSetText(this.dialog.txt_copy,Constants_XML_Ids.REQUEST_COPY_ALLIANCE_FUNDS_NOT_ENOUGH_RESOURCES);
         textFieldManager.saveAndSetText(this.dialog.txt_missing,Constants_XML_Ids.ALERT_COPY_MISSING_RESOURCES);
         this.dialog.btn_confirm.toolTipText = Constants_XML_Ids.REQUEST_TT_MISSING_RESOURCES_PREMIUM_EXECUTE;
         this.dialog.btn_cancel.toolTipText = GenericTextIds.BUTTON_CANCEL;
         this.dialog.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
         this.dialog.btn_confirm_premium.visible = false;
      }
      
      override public function show() : void
      {
         super.show();
         textFieldManager.saveAndSetText(this.dialog.btn_confirm.textField,Constants_XML_Ids.REQUEST_BTN_MISSING_RESOURCES_PREMIUM_EXECUTE);
         textFieldManager.saveAndSetText(this.dialog.btn_cancel.textField,GenericTextIds.BUTTON_CANCEL);
      }
      
      override protected function applyProperties() : void
      {
         super.applyProperties();
         var _loc1_:String = this.equalizeProperties.effectType;
         var _loc2_:AllianceEffectVO = GalaxyModel.ownAllianceData.getNextHigherEffectByType(_loc1_);
         var _loc3_:Number = Math.max(_loc2_.costTitan - GalaxyModel.ownAllianceData.donatedTitan,0);
         var _loc4_:Number = Math.max(_loc2_.costSilicon - GalaxyModel.ownAllianceData.donatedSilicon,0);
         var _loc5_:Number = Math.max(_loc2_.costEnergy - GalaxyModel.ownAllianceData.donatedEnergy,0);
         textFieldManager.setText(this.dialog.value0.txt_value,String(_loc3_));
         this.dialog.value0.icon_value.replaceIcon(Icon_Titan);
         this.dialog.value0.icon_value.toolTipText = Constants_XML_Ids.TERMS_RESOURCE_TITAN;
         textFieldManager.setText(this.dialog.value1.txt_value,String(_loc4_));
         this.dialog.value1.icon_value.replaceIcon(Icon_Silicon);
         this.dialog.value1.icon_value.toolTipText = Constants_XML_Ids.TERMS_RESOURCE_SILICON;
         textFieldManager.setText(this.dialog.value2.txt_value,String(_loc5_));
         this.dialog.value2.icon_value.replaceIcon(Icon_Energy);
         this.dialog.value2.icon_value.toolTipText = Constants_XML_Ids.TERMS_RESOURCE_ENERGY;
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         switch(param1.target)
         {
            case this.dialog.btn_confirm:
               this.onConfirm();
               hide();
               break;
            case this.dialog.btn_cancel:
               hide();
               break;
            case this.dialog.btn_close:
               hide();
         }
      }
      
      private function onConfirm() : void
      {
         var _loc7_:ShopComponent = null;
         var _loc8_:GalaxyUseAdditionalPremiumDialogProperties = null;
         var _loc1_:String = this.equalizeProperties.effectType;
         var _loc2_:AllianceEffectVO = GalaxyModel.ownAllianceData.getNextHigherEffectByType(_loc1_);
         var _loc3_:Number = Math.max(_loc2_.costTitan - GalaxyModel.ownAllianceData.donatedTitan,0);
         var _loc4_:Number = Math.max(_loc2_.costSilicon - GalaxyModel.ownAllianceData.donatedSilicon,0);
         var _loc5_:Number = Math.max(_loc2_.costEnergy - GalaxyModel.ownAllianceData.donatedEnergy,0);
         var _loc6_:* = GalaxyModel.stationData.stationResource.titan >= _loc3_;
         _loc6_ = GalaxyModel.stationData.stationResource.energy >= _loc5_ ? _loc6_ : false;
         _loc6_ = GalaxyModel.stationData.stationResource.silicon >= _loc4_ ? _loc6_ : false;
         if(_loc6_)
         {
            this.sendCommand(UseAdditionalPremiumEnum.DontUse,UseInstantEnum.DontUse);
         }
         else
         {
            _loc7_ = new ShopComponent();
            _loc7_.costEnergy = _loc5_;
            _loc7_.costTitan = _loc3_;
            _loc7_.costSilicon = _loc4_;
            _loc8_ = new GalaxyUseAdditionalPremiumDialogProperties();
            _loc8_.shopComponent = _loc7_;
            _loc8_.instant = UseInstantEnum.DontUse;
            _loc8_.basePremium = 0;
            _loc8_.useAdditionalPremium = UseAdditionalPremiumEnum.Use;
            _loc8_.functionConfirm = this.sendCommand;
            layoutManager.showDialog(GalaxyNotEnoughResourcesDialog.NAME,_loc8_);
         }
      }
      
      private function sendCommand(param1:UseAdditionalPremiumEnum, param2:UseInstantEnum) : void
      {
         var _loc3_:String = this.equalizeProperties.effectType;
         var _loc4_:AllianceEffectVO = GalaxyModel.ownAllianceData.getNextHigherEffectByType(_loc3_);
         var _loc5_:Object = new Object();
         _loc5_.WID = _loc4_.wodID;
         _loc5_.C = true;
         _loc5_.UAP = param1.bool;
         _loc5_.PWP = false;
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SAllianceEffectIncreaseVO(_loc5_));
      }
      
      public function get equalizeProperties() : GalaxyAllianceEqualizeResourcesDialogProperties
      {
         return properties as GalaxyAllianceEqualizeResourcesDialogProperties;
      }
      
      public function get dialog() : AllianceCompensateDialog
      {
         return disp as AllianceCompensateDialog;
      }
   }
}

