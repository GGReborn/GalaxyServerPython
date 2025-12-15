package com.goodgamestudios.galaxy.view.dialogs.alliance
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_Resources;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.SharedBalancing;
   import com.goodgamestudios.galaxy.controller.commandVO.alliance.C2SAllianceResourceDonationVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.components.amount.GalaxyWOSelectAmountComponent;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyDialog;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.utils.Dictionary;
   
   public class GalaxyAllianceRessourceDonationDialog extends GalaxyDialog
   {
      
      public static const NAME:String = "GalaxyAllianceRessourceDonationDialog";
      
      private const SIMPLE_HELP_NAME:String = "galaxyalliancemenupanel_effects";
      
      private var amountComponents:Dictionary;
      
      public function GalaxyAllianceRessourceDonationDialog(param1:Sprite)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         this.amountComponents = new Dictionary();
         this.amountComponents[Constants_Resources.SILICON] = new GalaxyWOSelectAmountComponent(this.donationDialog.siliconAmountComponent);
         this.amountComponents[Constants_Resources.TITAN] = new GalaxyWOSelectAmountComponent(this.donationDialog.titanAmountComponent);
         this.amountComponents[Constants_Resources.ENERGY] = new GalaxyWOSelectAmountComponent(this.donationDialog.energyAmountComponent);
         this.amountComponents[Constants_Resources.PREMIUM] = new GalaxyWOSelectAmountComponent(this.donationDialog.premiumAmountComponent);
         textFieldManager.saveAndSetText(this.donationDialog.txt_title,Constants_XML_Ids.ALLIANCEMENU_TITLE_FUNDS_DEPOSIT);
         textFieldManager.saveAndSetText(this.donationDialog.txt_copy,Constants_XML_Ids.ALLIANCEMENU_COPY_FUNDS_DEPOSIT);
         this.donationDialog.btn_confirm_deposit.toolTipText = Constants_XML_Ids.ALLIANCEMENU_TT_FUNDS_DEPOSIT;
         this.donationDialog.icon_energy.toolTipText = Constants_XML_Ids.TERMS_RESOURCE_ENERGY;
         this.donationDialog.icon_premium.toolTipText = Constants_XML_Ids.TERMS_TT_PREMIUM_CURRENCY;
         this.donationDialog.icon_slicon.toolTipText = Constants_XML_Ids.TERMS_RESOURCE_SILICON;
         this.donationDialog.icon_titan.toolTipText = Constants_XML_Ids.TERMS_RESOURCE_TITAN;
      }
      
      override public function show() : void
      {
         super.show();
         textFieldManager.saveAndSetText(this.donationDialog.btn_confirm_deposit.textField,Constants_XML_Ids.ALLIANCEMENU_TITLE_FUNDS_DEPOSIT);
         textFieldManager.saveAndSetText(this.donationDialog.btn_cancel_deposit.textField,GenericTextIds.BUTTON_CANCEL);
         this.donationDialog.btn_cancel.toolTipText = GenericTextIds.BUTTON_CLOSE;
         this.donationDialog.btn_cancel_deposit.toolTipText = GenericTextIds.BUTTON_CANCEL;
         this.donationDialog.btn_help.toolTipText = GenericTextIds.COMMON_HELP;
         this.setAmountComponents();
      }
      
      private function setAmountComponents() : void
      {
         var _loc1_:GalaxyWOSelectAmountComponent = null;
         for each(_loc1_ in this.amountComponents)
         {
            _loc1_.setButtonText(Constants_XML_Ids.ALLIANCEMENU_TT_FUNDS_MAX);
            _loc1_.show();
            _loc1_.unlocked();
         }
         this.resetAmountComponents();
         this.setPremiumComponent();
      }
      
      private function setPremiumComponent() : void
      {
         var _loc1_:GalaxyWOSelectAmountComponent = null;
         if(GalaxyModel.userData.userLevel < SharedBalancing.ALLIANCE_MIN_LEVEL_FOR_DONATE_PREMIUM && !GalaxyModel.userData.isPayUser)
         {
            _loc1_ = this.amountComponents[Constants_Resources.PREMIUM] as GalaxyWOSelectAmountComponent;
            _loc1_.setValues(0,0);
            _loc1_.setButtonText(Constants_XML_Ids.ALLIANCEMENU_TT_FUNDS_LOCKED_PREMIUM_DEPOSIT);
            _loc1_.lock();
            _loc1_.setLockedText(Constants_XML_Ids.ALLIANCEMENU_TT_FUNDS_LOCKED_PREMIUM_DEPOSIT,[SharedBalancing.ALLIANCE_MIN_LEVEL_FOR_DONATE_PREMIUM]);
         }
      }
      
      override public function hide() : void
      {
         var _loc1_:GalaxyWOSelectAmountComponent = null;
         for each(_loc1_ in this.amountComponents)
         {
            _loc1_.hide();
         }
         super.hide();
      }
      
      override public function addEventsOnInit() : void
      {
         super.addEventsOnInit();
         GalaxyModel.stationData.stationResource.resourceChangeSignal.add(this.onRessourceChange);
         GalaxyModel.ownAllianceData.resourceDonationSucceed.add(this.onResourceDonationSucceed);
      }
      
      override public function removeEventsOnDestroy() : void
      {
         GalaxyModel.stationData.stationResource.resourceChangeSignal.add(this.onRessourceChange);
         GalaxyModel.ownAllianceData.resourceDonationSucceed.remove(this.onResourceDonationSucceed);
         super.removeEventsOnDestroy();
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         switch(param1.target)
         {
            case this.donationDialog.btn_confirm_deposit:
               this.getAndSendDonation();
               break;
            case this.donationDialog.btn_cancel_deposit:
            case this.donationDialog.btn_cancel:
               this.hide();
               break;
            case this.donationDialog.btn_help:
               showSimpleHelpDialog(this.SIMPLE_HELP_NAME);
         }
      }
      
      private function onResourceDonationSucceed() : void
      {
         this.hide();
      }
      
      private function onRessourceChange() : void
      {
         this.resetMaxAmount();
      }
      
      private function resetMaxAmount() : void
      {
         var _loc1_:String = null;
         var _loc2_:Number = NaN;
         for(_loc1_ in this.amountComponents)
         {
            _loc2_ = this.getAvailableAmount(_loc1_);
            (this.amountComponents[_loc1_] as GalaxyWOSelectAmountComponent).maxAmount = _loc2_;
         }
         this.setPremiumComponent();
      }
      
      private function getAndSendDonation() : void
      {
         var _loc1_:Object = null;
         var _loc2_:Number = (this.amountComponents[Constants_Resources.ENERGY] as GalaxyWOSelectAmountComponent).currentAmount;
         var _loc3_:Number = (this.amountComponents[Constants_Resources.PREMIUM] as GalaxyWOSelectAmountComponent).currentAmount;
         var _loc4_:Number = (this.amountComponents[Constants_Resources.TITAN] as GalaxyWOSelectAmountComponent).currentAmount;
         var _loc5_:Number = (this.amountComponents[Constants_Resources.SILICON] as GalaxyWOSelectAmountComponent).currentAmount;
         if(_loc2_ > 0 || _loc3_ > 0 || _loc5_ > 0 || _loc4_ > 0)
         {
            _loc1_ = new Object();
            _loc1_.AT = _loc4_;
            _loc1_.AE = _loc2_;
            _loc1_.AS = _loc5_;
            _loc1_.AP = _loc3_;
            GalaxyModel.smartfoxClient.sendCommandVO(new C2SAllianceResourceDonationVO(_loc1_));
         }
      }
      
      private function resetAmountComponents() : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:String = null;
         var _loc1_:Number = 0;
         for(_loc3_ in this.amountComponents)
         {
            _loc2_ = this.getAvailableAmount(_loc3_);
            (this.amountComponents[_loc3_] as GalaxyWOSelectAmountComponent).setValues(_loc1_,_loc2_);
         }
      }
      
      private function getAvailableAmount(param1:String) : Number
      {
         switch(param1)
         {
            case Constants_Resources.ENERGY:
               return GalaxyModel.stationData.stationResource.energy;
            case Constants_Resources.PREMIUM:
               return GalaxyModel.userData.premium;
            case Constants_Resources.SILICON:
               return GalaxyModel.stationData.stationResource.silicon;
            case Constants_Resources.TITAN:
               return GalaxyModel.stationData.stationResource.titan;
            default:
               throw new Error("Unknown ressource type");
         }
      }
      
      public function get donationDialog() : AllianceResourceDonationDialog
      {
         return disp as AllianceResourceDonationDialog;
      }
   }
}

