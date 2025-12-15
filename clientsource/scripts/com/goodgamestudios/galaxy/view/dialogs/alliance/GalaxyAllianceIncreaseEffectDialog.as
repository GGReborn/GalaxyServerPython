package com.goodgamestudios.galaxy.view.dialogs.alliance
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_Alliance;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.controller.commandVO.alliance.C2SAllianceEffectIncreaseVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.PremiumButtonModel;
   import com.goodgamestudios.galaxy.model.components.alliance.vo.AllianceEffectVO;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyDialog;
   import com.goodgamestudios.galaxy.view.dialogs.alliance.properties.GalaxyAllianceEqualizeResourcesDialogProperties;
   import com.goodgamestudios.galaxy.view.dialogs.alliance.properties.GalaxyAllianceIncreaseEffectDialogProperties;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class GalaxyAllianceIncreaseEffectDialog extends GalaxyDialog
   {
      
      public static const NAME:String = "GalaxyAllianceIncreaseEffectDialog";
      
      private var premiumButton:PremiumButtonModel;
      
      public function GalaxyAllianceIncreaseEffectDialog(param1:Sprite)
      {
         super(param1);
         this.premiumButton = new PremiumButtonModel(this.increaseEffectDialog.btn_upgrade_premium);
      }
      
      override public function show() : void
      {
         super.show();
         var _loc1_:String = this.increaseEffectProperties.effectType;
         this.parseEffectByType(_loc1_);
         this.checkAndSetAvailbility(_loc1_);
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         GalaxyModel.ownAllianceData.allianceEffectChanged.add(this.onAllianceEffectIncreased);
         GalaxyModel.ownAllianceData.allianceMemberStatusChangedSignal.add(this.onMemberStatusChanged);
      }
      
      override public function removeEventsOnHide() : void
      {
         GalaxyModel.ownAllianceData.allianceMemberStatusChangedSignal.remove(this.onMemberStatusChanged);
         GalaxyModel.ownAllianceData.allianceEffectChanged.remove(this.onAllianceEffectIncreased);
         super.removeEventsOnHide();
      }
      
      override public function destroy() : void
      {
         super.destroy();
         this.premiumButton.destroy();
      }
      
      private function onMemberStatusChanged() : void
      {
         var _loc1_:String = this.increaseEffectProperties.effectType;
         this.checkAndSetAvailbility(_loc1_);
      }
      
      private function onAllianceEffectIncreased() : void
      {
         hide();
      }
      
      private function parseEffectByType(param1:String) : void
      {
         var _loc2_:AllianceEffectVO = GalaxyModel.ownAllianceData.getNextHigherEffectByType(param1);
         textFieldManager.saveAndSetText(this.increaseEffectDialog.txt_title,Constants_XML_Ids.ALLIANCEMENU_TT_FUNDS_BOOST + param1.toLocaleLowerCase());
         textFieldManager.saveAndSetText(this.increaseEffectDialog.txt_title_question_increase_membercount,Constants_XML_Ids.REQUEST_COPY_FUNDS_BOOST + param1.toLocaleLowerCase(),[_loc2_.effectType]);
         if(param1 == Constants_Alliance.EFFECT_MEMBER_LIMIT)
         {
            textFieldManager.saveAndSetText(this.increaseEffectDialog.btn_upgrade.textField,Constants_XML_Ids.ALLIANCEMENU_BTN_FUNDS_BOOST_MEMBER_LIMIT);
            textFieldManager.setText(this.increaseEffectDialog.txt_copy_increase_member_advice,"");
            textFieldManager.saveAndSetText(this.increaseEffectDialog.txt_copy_increase_member_amount,Constants_XML_Ids.VALUES_ADD_NUMERIC_VALUE,[String(GalaxyModel.ownAllianceData.getStepSizeForEffect(_loc2_.effectType,_loc2_.step))]);
         }
         else
         {
            textFieldManager.saveAndSetText(this.increaseEffectDialog.btn_upgrade.textField,Constants_XML_Ids.REQUEST_BTN_ALLIANCE_FUNDS_EFFECT_BOOST);
            textFieldManager.saveAndSetText(this.increaseEffectDialog.txt_copy_increase_member_advice,Constants_XML_Ids.REQUEST_COPY_ALLIANCE_FUNDS_EFFECT_BOOST);
            textFieldManager.saveAndSetText(this.increaseEffectDialog.txt_copy_increase_member_amount,Constants_XML_Ids.VALUES_ADD_PERCENT_VALUE,[String(GalaxyModel.ownAllianceData.getStepSizeForEffect(_loc2_.effectType,_loc2_.step))]);
         }
         textFieldManager.saveAndSetText(this.increaseEffectDialog.txt_title_upgradecost,Constants_XML_Ids.REQUEST_COPY_ALLIANCE_FUNDS_EFFECT_BOOST_COST);
         textFieldManager.setText(this.increaseEffectDialog.value0.txt_value,String(_loc2_.costTitan));
         this.increaseEffectDialog.value0.icon_value.replaceIcon(Icon_Titan);
         this.increaseEffectDialog.value0.icon_value.toolTipText = Constants_XML_Ids.TERMS_RESOURCE_TITAN;
         textFieldManager.setText(this.increaseEffectDialog.value1.txt_value,String(_loc2_.costSilicon));
         this.increaseEffectDialog.value1.icon_value.replaceIcon(Icon_Silicon);
         this.increaseEffectDialog.value1.icon_value.toolTipText = Constants_XML_Ids.TERMS_RESOURCE_SILICON;
         textFieldManager.setText(this.increaseEffectDialog.value2.txt_value,String(_loc2_.costEnergy));
         this.increaseEffectDialog.value2.icon_value.replaceIcon(Icon_Energy);
         this.increaseEffectDialog.value2.icon_value.toolTipText = Constants_XML_Ids.TERMS_RESOURCE_ENERGY;
         textFieldManager.saveAndSetText(this.increaseEffectDialog.btn_upgrade_premium.textField,Constants_XML_Ids.ALLIANCEMENU_BTN_FUNDS_BOOST_PREMIUM);
         this.premiumButton.premiumCosts = _loc2_.costPremium;
         this.increaseEffectDialog.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
      }
      
      private function checkAndSetAvailbility(param1:String) : void
      {
         if(GalaxyModel.ownAllianceData.isNormalMember)
         {
            this.increaseEffectDialog.btn_upgrade.enableButton = false;
            this.increaseEffectDialog.btn_upgrade.toolTipText = Constants_XML_Ids.ALLIANCEMENU_TT_FUNCTION_LEADER_LOCKED;
            this.increaseEffectDialog.btn_upgrade_premium.enableButton = false;
            this.increaseEffectDialog.btn_upgrade_premium.toolTipText = Constants_XML_Ids.ALLIANCEMENU_TT_FUNCTION_LEADER_LOCKED;
         }
         else
         {
            this.increaseEffectDialog.btn_upgrade.enableButton = true;
            this.increaseEffectDialog.btn_upgrade.toolTipText = Constants_XML_Ids.ALLIANCEMENU_TT_FUNDS_BOOST + param1.toLocaleLowerCase();
            this.increaseEffectDialog.btn_upgrade_premium.enableButton = true;
            this.increaseEffectDialog.btn_upgrade_premium.toolTipText = Constants_XML_Ids.ALLIANCEMENU_TT_FUNDS_BOOST_PREMIUM;
         }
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
            case this.increaseEffectDialog.btn_upgrade:
               this.buyWithResources();
               break;
            case this.increaseEffectDialog.btn_upgrade_premium:
               this.buyWithPremium();
               break;
            case this.increaseEffectDialog.btn_close:
               hide();
         }
      }
      
      private function buyWithResources() : void
      {
         if(this.isAllianceLiqiudeByResource())
         {
            this.sendEffectCommand(false);
         }
         else
         {
            layoutManager.showDialog(GalaxyAllianceCompensateResourcesForEffectDialog.NAME,new GalaxyAllianceEqualizeResourcesDialogProperties(this.increaseEffectProperties.effectType));
         }
      }
      
      private function isAllianceLiqiudeByResource() : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc1_:AllianceEffectVO = GalaxyModel.ownAllianceData.getNextHigherEffectByType(this.increaseEffectProperties.effectType);
         _loc2_ = GalaxyModel.ownAllianceData.donatedEnergy >= _loc1_.costEnergy ? true : false;
         _loc2_ = GalaxyModel.ownAllianceData.donatedSilicon >= _loc1_.costSilicon ? _loc2_ : false;
         return GalaxyModel.ownAllianceData.donatedTitan >= _loc1_.costTitan ? _loc2_ : false;
      }
      
      private function buyWithPremium() : void
      {
         var _loc1_:AllianceEffectVO = GalaxyModel.ownAllianceData.getNextHigherEffectByType(this.increaseEffectProperties.effectType);
         var _loc2_:* = GalaxyModel.ownAllianceData.donatedPremium >= Math.ceil(GalaxyModel.costsData.getFinalCostsPremium(_loc1_.costPremium));
         if(_loc2_)
         {
            this.sendEffectCommand(true);
         }
         else
         {
            layoutManager.showDialog(GalaxyAllianceCompensatePremiumForEffectDialog.NAME,new GalaxyAllianceEqualizeResourcesDialogProperties(this.increaseEffectProperties.effectType));
         }
      }
      
      private function sendEffectCommand(param1:Boolean) : void
      {
         var _loc2_:AllianceEffectVO = GalaxyModel.ownAllianceData.getNextHigherEffectByType(this.increaseEffectProperties.effectType);
         var _loc3_:Object = new Object();
         _loc3_.WID = _loc2_.wodID;
         _loc3_.C = false;
         _loc3_.UAP = false;
         _loc3_.PWP = param1;
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SAllianceEffectIncreaseVO(_loc3_));
         hide();
      }
      
      private function get increaseEffectProperties() : GalaxyAllianceIncreaseEffectDialogProperties
      {
         return properties as GalaxyAllianceIncreaseEffectDialogProperties;
      }
      
      public function get increaseEffectDialog() : AllianceIncreaseEffectDialog
      {
         return disp as AllianceIncreaseEffectDialog;
      }
   }
}

