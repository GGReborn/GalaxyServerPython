package com.goodgamestudios.galaxy.view.dialogs.ammo
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.controller.commandVO.ammo.C2SAmmoBuyVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.PremiumButtonModel;
   import com.goodgamestudios.galaxy.view.components.amount.GalaxyWOSelectAmountComponent;
   import com.goodgamestudios.galaxy.view.components.wovalue.GalaxyWOValueResourceComponent;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyDialog;
   import com.goodgamestudios.galaxy.view.helper.WodPicHelper;
   import com.goodgamestudios.galaxy.view.worldobjectproperty.GalaxyWorldObjectViewProperties;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.AmmoPackageComponent;
   import com.goodgamestudios.galaxy.world.vo.component.AmountComponent;
   import com.goodgamestudios.galaxy.world.vo.component.ShopComponent;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.StringComponent;
   import com.goodgamestudios.textfield.textfield.vo.LocalizationVO;
   import com.goodgamestudios.textfield.textfield.vo.TextVO;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class GalaxyAmmoBuyDialog extends GalaxyDialog
   {
      
      public static const NAME:String = "GalaxyAmmoBuyDialog";
      
      private var amountComponent:GalaxyWOSelectAmountComponent;
      
      private var resourceComponent:GalaxyWOValueResourceComponent;
      
      private var premiumButton:PremiumButtonModel;
      
      public function GalaxyAmmoBuyDialog(param1:Sprite)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         this.amountComponent = new GalaxyWOSelectAmountComponent(this.dialog.ammoAmountComponent);
         this.amountComponent.setButtonText(Constants_XML_Ids.TERMS_TT_MAX_VALUE);
         this.resourceComponent = new GalaxyWOValueResourceComponent(this.dialog.resouceComponent);
         this.premiumButton = new PremiumButtonModel(this.dialog.btn_buy_premium);
         this.dialog.btn_buy.toolTipText = Constants_XML_Ids.BTN_TT_BUY_AMMO;
         this.dialog.btn_buy_premium.toolTipText = Constants_XML_Ids.BTN_TT_BUY_AMMO;
         this.dialog.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
      }
      
      override public function show() : void
      {
         super.show();
         this.setValueComponent(1,this.ammoProperties.vo);
         this.toggleBuyButtons();
         this.setCosts(1);
         var _loc1_:StringComponent = this.ammoProperties.vo.getComponent(StringComponent.TYPE) as StringComponent;
         var _loc2_:String = this.ammoProperties.vo.type + "_" + this.ammoProperties.vo.name + "_" + _loc1_.textId;
         WodPicHelper.addWodPicWithClassName(_loc2_,this.dialog.assetHolder);
         textFieldManager.registerTextField(this.dialog.btn_buy.textField,new LocalizationVO(Constants_XML_Ids.BTN_BUY_AMMO));
         textFieldManager.registerTextField(this.dialog.btn_buy_premium.textField,new LocalizationVO(Constants_XML_Ids.BTN_BUY_AMMO));
         textFieldManager.registerTextField(this.dialog.txt_add_ammo,new LocalizationVO(Constants_XML_Ids.TERMS_BUY_MAGAZINE));
         textFieldManager.registerTextField(this.dialog.txt_deal_info,new LocalizationVO(Constants_XML_Ids.TERMS_INFO_MAGAZINE));
         textFieldManager.registerTextField(this.dialog.txt_advice,new LocalizationVO(Constants_XML_Ids.AMMO_DESCRIPTION_FUNCTION));
         textFieldManager.registerTextField(this.dialog.txt_ammo_name,new LocalizationVO(Constants_XML_Ids.WINDOW_TITLE_BUY_AMMO));
         textFieldManager.registerTextField(this.dialog.txt_resources,new LocalizationVO(Constants_XML_Ids.TERMS_COPY_COST));
         var _loc3_:AmmoPackageComponent = this.ammoProperties.vo.getComponent(AmmoPackageComponent.TYPE) as AmmoPackageComponent;
         var _loc4_:GalaxyWorldObjectVO = GalaxyModel.ammoData.getAmmoByWodID(_loc3_.ammunitionBaseID);
         var _loc5_:AmountComponent = _loc4_.getComponent(AmountComponent.TYPE) as AmountComponent;
         textFieldManager.registerTextField(this.dialog.ammoAmount.txt_value,new TextVO(_loc5_.amount.toString()));
         this.amountComponent.show();
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         this.amountComponent.changeAmountSignal.add(this.onAmountChanged);
         GalaxyModel.costsData.primeOfferStartedSignal.add(this.setCosts);
         GalaxyModel.costsData.primeOfferEndedSignal.add(this.setCosts);
      }
      
      override public function hide() : void
      {
         this.amountComponent.hide();
         super.hide();
      }
      
      override public function removeEventsOnHide() : void
      {
         this.amountComponent.changeAmountSignal.remove(this.onAmountChanged);
         GalaxyModel.costsData.primeOfferStartedSignal.remove(this.setCosts);
         GalaxyModel.costsData.primeOfferEndedSignal.remove(this.setCosts);
         super.removeEventsOnHide();
      }
      
      override public function destroy() : void
      {
         super.destroy();
         this.premiumButton.destroy();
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
            case this.dialog.btn_buy:
            case this.dialog.btn_buy_premium:
               this.onBuyAmmo();
               this.hide();
               break;
            case this.dialog.btn_close:
               this.hide();
         }
      }
      
      private function onBuyAmmo() : void
      {
         var _loc1_:int = this.ammoProperties.vo.wodId;
         var _loc2_:Number = this.amountComponent.currentAmount;
         var _loc3_:Object = new Object();
         _loc3_.A = _loc2_;
         _loc3_.ID = _loc1_;
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SAmmoBuyVO(_loc3_));
      }
      
      private function onAmountChanged(param1:Number) : void
      {
         this.setCosts(param1);
      }
      
      private function toggleBuyButtons() : void
      {
         var _loc1_:ShopComponent = this.ammoProperties.vo.getComponent(ShopComponent.TYPE) as ShopComponent;
         if(_loc1_.isPremiumOnly)
         {
            this.dialog.btn_buy_premium.visible = true;
            this.dialog.btn_buy.visible = false;
         }
         else
         {
            this.dialog.btn_buy_premium.visible = false;
            this.dialog.btn_buy.visible = true;
         }
      }
      
      private function setCosts(param1:Number = 0) : void
      {
         if(this.amountComponent.currentAmount == 0 && param1 == 0)
         {
            param1 = 1;
         }
         else if(this.amountComponent.currentAmount > 0 && param1 == 0)
         {
            param1 = this.amountComponent.currentAmount;
         }
         this.resourceComponent.addValues(this.ammoProperties.vo,param1);
         var _loc2_:ShopComponent = this.ammoProperties.vo.getComponent(ShopComponent.TYPE) as ShopComponent;
         if(_loc2_.isPremiumOnly)
         {
            this.premiumButton.premiumCosts = _loc2_.costPremium * param1;
         }
         else
         {
            this.dialog.btn_buy.enableButton = GalaxyModel.stationData.stationResource.playerHasEnoughRessourcesToBuy(_loc2_,param1);
         }
      }
      
      private function setValueComponent(param1:Number, param2:GalaxyWorldObjectVO) : void
      {
         var _loc4_:Number = NaN;
         var _loc3_:ShopComponent = param2.getComponent(ShopComponent.TYPE) as ShopComponent;
         if(_loc3_.isPremiumOnly)
         {
            _loc4_ = Math.floor(GalaxyModel.userData.premium / _loc3_.modifiedCostPremium);
         }
         else
         {
            _loc4_ = GalaxyModel.stationData.stationResource.maxAmountByResources(_loc3_);
         }
         _loc4_ = Math.max(1,_loc4_);
         this.amountComponent.setValues(1,_loc4_);
      }
      
      private function get dialog() : AmmoBuyDialog
      {
         return disp as AmmoBuyDialog;
      }
      
      private function get ammoProperties() : GalaxyWorldObjectViewProperties
      {
         return properties as GalaxyWorldObjectViewProperties;
      }
   }
}

