package com.goodgamestudios.galaxy.view.dialogs.alliance
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_Alliance;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.enums.bools.UseAdditionalPremiumEnum;
   import com.goodgamestudios.galaxy.constants.enums.bools.UseInstantEnum;
   import com.goodgamestudios.galaxy.constants.shared.SharedBalancing;
   import com.goodgamestudios.galaxy.controller.commandVO.alliance.C2SAllianceChangeNameVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.PremiumButtonModel;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyDialog;
   import com.goodgamestudios.galaxy.view.dialogs.notenough.GalaxyNotEnoughPremiumDialog;
   import com.goodgamestudios.galaxy.view.dialogs.properties.GalaxyUseAdditionalPremiumDialogProperties;
   import com.goodgamestudios.galaxy.view.dialogs.standard.properties.GalaxyStandardYesNoDialogProperties;
   import com.goodgamestudios.galaxy.world.vo.component.ShopComponent;
   import com.goodgamestudios.stringhelper.TextValide;
   import flash.display.Sprite;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.text.TextFieldType;
   
   public class GalaxyAllianceChangeNameDialog extends GalaxyDialog
   {
      
      public static const NAME:String = "GalaxyAllianceChangeNameDialog";
      
      private var premiumButton:PremiumButtonModel;
      
      public function GalaxyAllianceChangeNameDialog(param1:Sprite)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         this.premiumButton = new PremiumButtonModel(this.dialog.btn_premium);
      }
      
      override public function show() : void
      {
         super.show();
         this.onAllyNameChanged();
         this.fillTexts();
         this.fillPriceInfo();
         this.setAcceptBtn();
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         GalaxyModel.costsData.primeOfferStartedSignal.add(this.fillPriceInfo);
         GalaxyModel.costsData.primeOfferEndedSignal.add(this.fillPriceInfo);
         GalaxyModel.ownAllianceData.allianceNameChangedSignal.add(this.onAllyNameChanged);
      }
      
      override public function removeEventsOnHide() : void
      {
         super.removeEventsOnHide();
         GalaxyModel.costsData.primeOfferStartedSignal.remove(this.fillPriceInfo);
         GalaxyModel.costsData.primeOfferEndedSignal.remove(this.fillPriceInfo);
         GalaxyModel.ownAllianceData.allianceNameChangedSignal.remove(this.onAllyNameChanged);
      }
      
      override public function destroy() : void
      {
         super.destroy();
         this.premiumButton.destroy();
      }
      
      override protected function onKeyUp(param1:KeyboardEvent) : void
      {
         this.setAcceptBtn();
         super.onKeyUp(param1);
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
            case this.dialog.btn_cancel:
               hide();
               break;
            case this.dialog.btn_premium:
               this.onExecuteChangeName();
         }
      }
      
      private function onAllyNameChanged() : void
      {
         textFieldManager.setText(this.dialog.txt_input_alliance_name,GalaxyModel.ownAllianceData.allianceName,false);
      }
      
      private function setAcceptBtn() : void
      {
         var _loc1_:String = this.dialog.txt_input_alliance_name.text;
         if(_loc1_ == GalaxyModel.ownAllianceData.allianceName)
         {
            this.dialog.btn_premium.toolTipText = Constants_XML_Ids.REQUEST_TT_ALLIANCE_FUNDS_ALLIANCE_NAME_LOCKED_EDIT_NEW;
            this.dialog.btn_premium.enableButton = false;
         }
         else if(_loc1_.length == 0)
         {
            this.dialog.btn_premium.toolTipText = GenericTextIds.ERROR_NAME_EMPTY;
            this.dialog.btn_premium.enableButton = false;
         }
         else if(_loc1_.length < Constants_Alliance.MIN_ALLIANCE_NAME_LENGTH)
         {
            this.dialog.btn_premium.toolTipText = Constants_XML_Ids.ALLIANCEMENU_TT_ALLIANCE_ESTABLISH_NAME_TO_SHORT;
            this.dialog.btn_premium.enableButton = false;
         }
         else if(!TextValide.isSmartFoxValide(_loc1_))
         {
            this.dialog.btn_premium.toolTipText = Constants_XML_Ids.ALLIANCEMENU_TT_ALLIANCE_ESTABLISH_SPECIAL_CHARACTER;
            this.dialog.btn_premium.enableButton = false;
         }
         else if(!isNaN(Number(_loc1_)))
         {
            this.dialog.btn_premium.toolTipText = Constants_XML_Ids.ALLIANCEMENU_TT_ALLIANCE_ESTABLISH_MISSING_LETTERS;
            this.dialog.btn_premium.enableButton = false;
         }
         else
         {
            this.dialog.btn_premium.toolTipText = Constants_XML_Ids.REQUEST_BTN_ALLIANCE_FUNDS_ALLIANCE_NAME_EDIT;
            this.dialog.btn_premium.enableButton = true;
         }
      }
      
      private function fillTexts() : void
      {
         textFieldManager.saveAndSetText(this.dialog.txt_dialog_title,Constants_XML_Ids.REQUEST_TITLE_ALLIANCE_FUNDS_ALLIANCE_NAME_EDIT);
         textFieldManager.saveAndSetText(this.dialog.txt_dialog_copy,Constants_XML_Ids.REQUEST_COPY_ALLIANCE_FUNDS_ALLIANCE_NAME_EDIT);
         textFieldManager.saveAndSetText(this.dialog.txt_copy_cost,Constants_XML_Ids.REQUEST_COPY_ALLIANCE_FUNDS_ALLIANCE_NAME_EDIT_COST);
         textFieldManager.saveAndSetText(this.dialog.btn_premium.textField,Constants_XML_Ids.REQUEST_BTN_ALLIANCE_FUNDS_ALLIANCE_NAME_EDIT);
         textFieldManager.saveAndSetText(this.dialog.btn_cancel.textField,GenericTextIds.BUTTON_CANCEL);
         this.dialog.btn_cancel.toolTipText = GenericTextIds.BUTTON_CANCEL;
         this.dialog.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
         this.dialog.txt_input_alliance_name.type = TextFieldType.INPUT;
         this.dialog.txt_input_alliance_name.maxChars = Constants_Alliance.MAX_ALLIANCE_NAME_LENGTH;
      }
      
      private function fillPriceInfo() : void
      {
         textFieldManager.setText(this.dialog.txt_cost_titan,String(SharedBalancing.ALLIANCE_RENAMING_COSTS_TITAN));
         textFieldManager.setText(this.dialog.txt_cost_energy,String(SharedBalancing.ALLIANCE_RENAMING_COSTS_ENERGY));
         textFieldManager.setText(this.dialog.txt_cost_silicon,String(SharedBalancing.ALLIANCE_RENAMING_COSTS_SILICON));
         textFieldManager.setText(this.dialog.txt_cost_premium,String(GalaxyModel.costsData.getFinalCostsPremium(SharedBalancing.ALLIANCE_RENAMING_COSTS_PREMIUM)));
         this.premiumButton.premiumCosts = SharedBalancing.ALLIANCE_RENAMING_COSTS_PREMIUM;
      }
      
      private function onExecuteChangeName() : void
      {
         if(GalaxyModel.ownAllianceData.allianceName == this.dialog.txt_input_alliance_name.text)
         {
            return;
         }
         if(this.insufficentResourcesInAllyBank())
         {
            this.checkEnoughOwnResources();
            return;
         }
         this.finalizeExecution(UseAdditionalPremiumEnum.DontUse,UseInstantEnum.DontUse);
      }
      
      private function checkEnoughOwnResources() : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc8_:GalaxyUseAdditionalPremiumDialogProperties = null;
         var _loc1_:Boolean = true;
         _loc2_ = Math.max(0,SharedBalancing.ALLIANCE_RENAMING_COSTS_TITAN - (GalaxyModel.ownAllianceData.donatedTitan + GalaxyModel.stationData.stationResource.titan));
         _loc4_ = Math.max(0,SharedBalancing.ALLIANCE_RENAMING_COSTS_ENERGY - (GalaxyModel.ownAllianceData.donatedEnergy + GalaxyModel.stationData.stationResource.energy));
         _loc3_ = Math.max(0,SharedBalancing.ALLIANCE_RENAMING_COSTS_SILICON - (GalaxyModel.ownAllianceData.donatedSilicon + GalaxyModel.stationData.stationResource.silicon));
         if(GalaxyModel.ownAllianceData.donatedTitan + GalaxyModel.stationData.stationResource.titan < SharedBalancing.ALLIANCE_RENAMING_COSTS_TITAN)
         {
            _loc1_ = false;
         }
         if(GalaxyModel.ownAllianceData.donatedEnergy + GalaxyModel.stationData.stationResource.energy < SharedBalancing.ALLIANCE_RENAMING_COSTS_ENERGY)
         {
            _loc1_ = false;
         }
         if(GalaxyModel.ownAllianceData.donatedSilicon + GalaxyModel.stationData.stationResource.silicon < SharedBalancing.ALLIANCE_RENAMING_COSTS_SILICON)
         {
            _loc1_ = false;
         }
         if(GalaxyModel.userData.premium + GalaxyModel.ownAllianceData.donatedPremium < GalaxyModel.costsData.getFinalCostsPremium(SharedBalancing.ALLIANCE_RENAMING_COSTS_PREMIUM))
         {
            layoutManager.showDialog(GalaxyNotEnoughPremiumDialog.NAME,new GalaxyStandardYesNoDialogProperties(Constants_XML_Ids.WARNING_TITLE_NOT_ENOUGH_PREMIUM,Constants_XML_Ids.WARNING_COPY_NOT_ENOUGH_PREMIUM,controller.onClickMoreMoney,null,null,GenericTextIds.BUTTON_YES,GenericTextIds.BUTTON_CLOSE));
            hide();
            return;
         }
         var _loc5_:ShopComponent = new ShopComponent();
         _loc5_.costEnergy = _loc4_;
         _loc5_.costTitan = _loc2_;
         _loc5_.costSilicon = _loc3_;
         _loc5_.costPremium = Math.max(Math.ceil(GalaxyModel.costsData.getFinalCostsPremium(SharedBalancing.ALLIANCE_RENAMING_COSTS_PREMIUM)) - GalaxyModel.ownAllianceData.donatedPremium,0);
         if(!_loc1_)
         {
            _loc8_ = new GalaxyUseAdditionalPremiumDialogProperties(_loc5_,1,UseInstantEnum.Use,UseAdditionalPremiumEnum.Use,this.finalizeExecution,null,SharedBalancing.ALLIANCE_RENAMING_COSTS_PREMIUM);
            layoutManager.showDialog(GalaxyUseOwnPremiumForResourcesDialog.NAME,_loc8_);
            return;
         }
         var _loc6_:ShopComponent = new ShopComponent();
         _loc6_.costTitan = Math.max(0,SharedBalancing.ALLIANCE_RENAMING_COSTS_TITAN - GalaxyModel.ownAllianceData.donatedTitan);
         _loc6_.costSilicon = Math.max(0,SharedBalancing.ALLIANCE_RENAMING_COSTS_SILICON - GalaxyModel.ownAllianceData.donatedSilicon);
         _loc6_.costEnergy = Math.max(0,SharedBalancing.ALLIANCE_RENAMING_COSTS_ENERGY - GalaxyModel.ownAllianceData.donatedEnergy);
         _loc6_.costPremium = Math.max(0,SharedBalancing.ALLIANCE_RENAMING_COSTS_PREMIUM);
         var _loc7_:GalaxyUseAdditionalPremiumDialogProperties = new GalaxyUseAdditionalPremiumDialogProperties(_loc6_,1,UseInstantEnum.Use,UseAdditionalPremiumEnum.DontUse,this.finalizeExecution,null);
         layoutManager.showDialog(GalaxyAllianceUseOwnResourcesDialog.NAME,_loc7_);
      }
      
      private function insufficentResourcesInAllyBank() : Boolean
      {
         var _loc1_:Boolean = false;
         if(GalaxyModel.ownAllianceData.donatedTitan < SharedBalancing.ALLIANCE_RENAMING_COSTS_TITAN)
         {
            _loc1_ = true;
         }
         if(GalaxyModel.ownAllianceData.donatedSilicon < SharedBalancing.ALLIANCE_RENAMING_COSTS_SILICON)
         {
            _loc1_ = true;
         }
         if(GalaxyModel.ownAllianceData.donatedEnergy < SharedBalancing.ALLIANCE_RENAMING_COSTS_ENERGY)
         {
            _loc1_ = true;
         }
         if(GalaxyModel.ownAllianceData.donatedPremium < GalaxyModel.costsData.getFinalCostsPremium(SharedBalancing.ALLIANCE_RENAMING_COSTS_PREMIUM))
         {
            _loc1_ = true;
         }
         return _loc1_;
      }
      
      private function finalizeExecution(param1:UseAdditionalPremiumEnum, param2:UseInstantEnum) : void
      {
         var _loc3_:String = this.dialog.txt_input_alliance_name.text;
         textFieldManager.setText(this.dialog.txt_input_alliance_name,GalaxyModel.ownAllianceData.allianceName);
         _loc3_ = TextValide.getValideSmartFoxJSONTextMessage(_loc3_);
         var _loc4_:Object = new Object();
         _loc4_.AN = _loc3_;
         _loc4_.OR = param2.bool;
         _loc4_.UAP = param1.bool;
         _loc4_.AID = GalaxyModel.ownAllianceData.allianceId;
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SAllianceChangeNameVO(_loc4_));
         hide();
      }
      
      public function get dialog() : AllianceChangeNameDialog
      {
         return disp as AllianceChangeNameDialog;
      }
   }
}

