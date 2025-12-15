package com.goodgamestudios.galaxy.view.panels.premiumshop
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.tutorial.steps.UseResourcePackageTutorialStep;
   import com.goodgamestudios.galaxy.view.helper.SortButtonVO;
   import com.goodgamestudios.galaxy.view.panels.GalaxyPanel;
   import com.goodgamestudios.galaxy.view.panels.IGalaxyConflictingPanel;
   import com.goodgamestudios.galaxy.view.panels.premiumshop.list.GalaxyPremiumBoosterShopWOListComponent;
   import com.goodgamestudios.galaxy.view.panels.premiumshop.list.GalaxyPremiumConsumableShopWOListComponent;
   import com.goodgamestudios.galaxy.view.panels.premiumshop.list.GalaxyPremiumResourceShopWOListComponent;
   import com.goodgamestudios.galaxy.view.panels.premiumshop.list.GalaxyPremiumWeaponShopWOListComponent;
   import com.goodgamestudios.galaxy.view.panels.premiumshop.list.PremiumShopWOListComponent;
   import com.goodgamestudios.galaxy.view.panels.premiumshop.preview.GalaxyPremiumShopPanelBoosterItemPreview;
   import com.goodgamestudios.galaxy.view.panels.premiumshop.preview.GalaxyPremiumShopPanelConsumableItemPreview;
   import com.goodgamestudios.galaxy.view.panels.premiumshop.preview.GalaxyPremiumShopPanelResourceItemPreview;
   import com.goodgamestudios.galaxy.view.panels.premiumshop.preview.GalaxyPremiumShopPanelWeaponItemPreview;
   import com.goodgamestudios.galaxy.view.panels.premiumshop.preview.IGalaxyPremiumShopPanelItemPreview;
   import com.goodgamestudios.galaxy.view.panels.premiumshop.properties.GalaxyPremiumShopPanelProperties;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.ShopComponent;
   import com.gskinner.motion.GTween;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   
   public class GalaxyPremiumShopPanel extends GalaxyPanel implements IGalaxyConflictingPanel
   {
      
      public static const NAME:String = "GalaxyPremiumShopPanel";
      
      public var shopList:PremiumShopWOListComponent;
      
      public var currentCategory:String;
      
      private var _selectedVO:GalaxyWorldObjectVO;
      
      private var tickerSingleTextWidth:Number = 0;
      
      private var tickerTween:GTween;
      
      public var itemPreview:IGalaxyPremiumShopPanelItemPreview;
      
      public function GalaxyPremiumShopPanel(param1:DisplayObject)
      {
         super(param1);
         index = PANEL_INDEX_PREMIUM_SHOP;
         this.initButtonList();
         this.panel.boosterShopList.visible = false;
         this.panel.weaponShopList.visible = false;
         this.panel.consumableShopList.visible = false;
         this.panel.resourceShopList.visible = false;
         this.panel.btn_weapons.visible = false;
         this.panel.btn_weapons.enableButton = false;
         this.panel.btn_weapons.isSelected = false;
      }
      
      private function refreshPreview() : void
      {
         var _loc1_:ShopComponent = null;
         if(this._selectedVO)
         {
            this.itemPreview.resetPreview();
            _loc1_ = this._selectedVO.getComponent(ShopComponent.TYPE) as ShopComponent;
            this.itemPreview.fillPreview(this._selectedVO,_loc1_);
         }
      }
      
      private function initButtonList() : void
      {
         zSortButtonList = new Vector.<SortButtonVO>();
         zSortButtonList.push(new SortButtonVO(Constants_Basic.PREMIUM_BOOSTER,this.panel.btn_booster));
         zSortButtonList.push(new SortButtonVO(Constants_Basic.PREMIUM_RESOURCES,this.panel.btn_resource));
         zSortButtonList.push(new SortButtonVO(Constants_Basic.PREMIUM_CONSUMABLES,this.panel.btn_consumables));
         zSortButtonList.push(new SortButtonVO(Constants_Basic.BUILDING_CATEGORY_MILITARY,this.panel.btn_weapons));
      }
      
      override protected function init() : void
      {
         super.init();
         this.panel.btn_booster.toolTipText = Constants_XML_Ids.PREMIUMSHOP_TT_TAB_BONUS;
         this.panel.btn_consumables.toolTipText = Constants_XML_Ids.PREMIUMSHOP_TT_TAB_GENERAL;
         this.panel.btn_weapons.toolTipText = Constants_XML_Ids.TERMS_COMING_SOON;
         this.panel.btn_resource.toolTipText = Constants_XML_Ids.PREMIUMSHOP_TT_TAB_RESOURCE;
         this.panel.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
         this.panel.btn_help.toolTipText = GenericTextIds.COMMON_HELP;
         this.panel.premium_info.iconPremium.toolTipText = Constants_XML_Ids.TERMS_TT_PREMIUM_CURRENCY;
         this.panel.premium_info.btn_buy_premium.toolTipText = Constants_XML_Ids.TERMS_TT_PREMIUM_CURRENCY_ADD;
         textFieldManager.saveAndSetText(this.panel.txt_title,Constants_XML_Ids.PREMIUMSHOP_TITLE_PREMIUMSHOP);
         this.setupTicker();
         loadBackGround(NAME);
      }
      
      override public function show() : void
      {
         super.show();
         layoutManager.lockScreens();
         var _loc1_:MovieClip = this.panel.comp_itemPreview;
         _loc1_.used_clip.alpha = 0;
         textFieldManager.saveAndSetText(_loc1_.btn_buy.textField,Constants_XML_Ids.PREMIUMSHOP_BUY);
         if(this.premiumShopProperties)
         {
            this.changeCategory(this.premiumShopProperties.category);
         }
         else
         {
            if(!this.shopList || !this.currentCategory || GalaxyModel.tutorialData.active)
            {
               this.changeCategory(Constants_Basic.PREMIUM_RESOURCES);
            }
            else
            {
               this.changeCategory(this.currentCategory);
            }
            if(this.selectedVO)
            {
               this.onItemSelected(this.selectedVO.wodId);
            }
            else
            {
               this.onItemSelected(this.shopList.defaultItemWodID);
            }
         }
         this.onCurrencyChange();
         this.onStartTweenTicker();
         this.setupButtons();
         if(GalaxyModel.tutorialData.active && GalaxyModel.tutorialData.currentStep is UseResourcePackageTutorialStep)
         {
            GalaxyModel.tutorialData.currentStep.processUserInteraction(this.show);
         }
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         GalaxyModel.globalInventory.slotListChanged.add(this.onChangeInventory);
         GalaxyModel.userData.premiumChangeSignal.add(this.onCurrencyChange);
         GalaxyModel.premiumShopData.onBoughtConfirmedSignal.add(this.onBoughtConfirmed);
         GalaxyModel.premiumShopData.onUsedConfirmedSignal.add(this.onUsedConfirmed);
         GalaxyModel.playerBooster.changePlayerBoosterSignal.add(this.onChangePlayerBooster);
         GalaxyModel.costsData.primeOfferStartedSignal.add(this.refreshPreview);
         GalaxyModel.costsData.primeOfferEndedSignal.add(this.refreshPreview);
      }
      
      override public function hide() : void
      {
         super.hide();
         this.currentCategory = null;
         layoutManager.unlockScreens();
         if(this.shopList)
         {
            this.shopList.hide();
         }
         if(this.itemPreview)
         {
            this.itemPreview.hide();
         }
         if(this.tickerTween)
         {
            this.tickerTween.end();
         }
      }
      
      override public function removeEventsOnHide() : void
      {
         super.removeEventsOnHide();
         GalaxyModel.globalInventory.slotListChanged.remove(this.onChangeInventory);
         GalaxyModel.userData.premiumChangeSignal.remove(this.onCurrencyChange);
         GalaxyModel.premiumShopData.onBoughtConfirmedSignal.remove(this.onBoughtConfirmed);
         GalaxyModel.premiumShopData.onUsedConfirmedSignal.remove(this.onUsedConfirmed);
         GalaxyModel.playerBooster.changePlayerBoosterSignal.remove(this.onChangePlayerBooster);
         GalaxyModel.costsData.primeOfferStartedSignal.remove(this.refreshPreview);
         GalaxyModel.costsData.primeOfferEndedSignal.remove(this.refreshPreview);
      }
      
      private function onChangeInventory() : void
      {
         this.shopList.fillItemsByGroup();
         if(this._selectedVO)
         {
            this.onItemSelected(this._selectedVO.wodId,true);
         }
      }
      
      private function onCurrencyChange() : void
      {
         textFieldManager.setText(this.panel.premium_info.txt_amount,GalaxyModel.userData.premium.toString());
      }
      
      private function onBoughtConfirmed() : void
      {
         this.onPremiumShopActionConfirmed(Constants_XML_Ids.PREMIUMSHOP_COPY_BOUGHT);
      }
      
      private function onUsedConfirmed() : void
      {
         this.onPremiumShopActionConfirmed(Constants_XML_Ids.PREMIUMSHOP_COPY_USED);
      }
      
      private function onPremiumShopActionConfirmed(param1:String) : void
      {
         var _loc2_:MovieClip = this.panel.comp_itemPreview.used_clip;
         textFieldManager.saveAndSetText(_loc2_.txt_label,param1);
         this.itemPreview.tweenUsedBoughtLayer();
         if(this._selectedVO)
         {
            this.onItemSelected(this._selectedVO.wodId,true);
         }
      }
      
      private function onChangePlayerBooster() : void
      {
         if(this._selectedVO)
         {
            this.onItemSelected(this._selectedVO.wodId,true);
         }
      }
      
      private function setupTicker() : void
      {
         var _loc1_:String = GalaxyModel.languageData.getTextById(Constants_XML_Ids.PREMIUMSHOP_COPY_MARQUEE);
         this.panel.tickerMC.ticker.txt_ticker.text = _loc1_;
         this.tickerSingleTextWidth = (this.panel.tickerMC.ticker.txt_ticker as TextField).textWidth;
         var _loc2_:uint = Math.ceil(this.panel.tickerMC.ticker.width / this.tickerSingleTextWidth) + 1;
         var _loc3_:uint = 0;
         while(_loc3_ < _loc2_)
         {
            _loc1_ += _loc1_;
            _loc3_++;
         }
         this.panel.tickerMC.ticker.txt_ticker.text = _loc1_;
         this.panel.tickerMC.ticker.txt_ticker.width = this.tickerSingleTextWidth * _loc2_ + 4;
         this.panel.tickerMC.cacheAsBitmap = true;
      }
      
      private function onStartTweenTicker() : void
      {
         this.panel.tickerMC.ticker.x = 0;
         this.tickerTween = new GTween(this.panel.tickerMC.ticker,5,{"x":-this.tickerSingleTextWidth});
         this.tickerTween.onComplete = this.onTickerTweenLeftComplete;
      }
      
      private function onTickerTweenLeftComplete(param1:GTween) : void
      {
         if(this.isVisible() == false)
         {
            this.panel.tickerMC.ticker.x = 0;
         }
         else
         {
            this.onStartTweenTicker();
         }
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         if(param1.target is BasicButton && (!(param1.target as BasicButton).enabled || (param1.target as BasicButton).isSelected))
         {
            return;
         }
         switch(param1.target)
         {
            case this.panel.btn_booster:
               this.changeCategory(Constants_Basic.PREMIUM_BOOSTER);
               break;
            case this.panel.btn_consumables:
               this.changeCategory(Constants_Basic.PREMIUM_CONSUMABLES);
               break;
            case this.panel.btn_weapons:
               this.changeCategory(Constants_Basic.PREMIUM_WEAPONS);
               break;
            case this.panel.btn_resource:
               this.changeCategory(Constants_Basic.PREMIUM_RESOURCES);
               break;
            case this.panel.btn_close:
               this.hide();
               break;
            case this.panel.premium_info.btn_buy_premium:
               controller.addExtraGold();
               break;
            case this.panel.btn_help:
               showSimpleHelpDialog(NAME,this.currentCategory);
         }
      }
      
      public function changeCategory(param1:String) : void
      {
         if(this.shopList)
         {
            this.shopList.itemSelectedSignal.remove(this.onItemSelected);
            this.shopList.hide();
            this.shopList.destroy();
         }
         if(this.itemPreview)
         {
            this.itemPreview.hide();
            this.itemPreview.destroy();
         }
         switch(param1)
         {
            case Constants_Basic.PREMIUM_BOOSTER:
               this.shopList = new GalaxyPremiumBoosterShopWOListComponent(this.panel.boosterShopList);
               this.itemPreview = new GalaxyPremiumShopPanelBoosterItemPreview(this.panel.comp_itemPreview);
               break;
            case Constants_Basic.PREMIUM_WEAPONS:
               this.shopList = new GalaxyPremiumWeaponShopWOListComponent(this.panel.weaponShopList);
               this.itemPreview = new GalaxyPremiumShopPanelWeaponItemPreview(this.panel.comp_itemPreview);
               break;
            case Constants_Basic.PREMIUM_CONSUMABLES:
               this.shopList = new GalaxyPremiumConsumableShopWOListComponent(this.panel.consumableShopList);
               this.itemPreview = new GalaxyPremiumShopPanelConsumableItemPreview(this.panel.comp_itemPreview);
               break;
            case Constants_Basic.PREMIUM_RESOURCES:
               this.shopList = new GalaxyPremiumResourceShopWOListComponent(this.panel.resourceShopList);
               this.itemPreview = new GalaxyPremiumShopPanelResourceItemPreview(this.panel.comp_itemPreview);
         }
         this.shopList.itemSelectedSignal.add(this.onItemSelected);
         this.shopList.fillItemsByGroup();
         this.shopList.show();
         this.currentCategory = param1;
         this.itemPreview.show();
         if(Boolean(this.premiumShopProperties) && this.premiumShopProperties.hasSelectedItemWodId())
         {
            this.onItemSelected(this.premiumShopProperties.selectedItemWodId);
         }
         else
         {
            this.onItemSelected(this.shopList.defaultItemWodID);
         }
         this.setupButtons();
         properties = null;
      }
      
      private function setupButtons() : void
      {
         this.initButtons();
         zSortButtons(this.panel);
         setCategoryButtonToTop(this.currentCategory,this.panel);
      }
      
      private function initButtons() : void
      {
         this.panel.btn_consumables.isSelected = this.currentCategory == Constants_Basic.PREMIUM_CONSUMABLES;
         this.panel.btn_weapons.enableButton = false;
         this.panel.btn_booster.isSelected = this.currentCategory == Constants_Basic.PREMIUM_BOOSTER;
         this.panel.btn_resource.isSelected = this.currentCategory == Constants_Basic.PREMIUM_RESOURCES;
      }
      
      public function onItemSelected(param1:int, param2:Boolean = false) : void
      {
         var _loc3_:GalaxyWorldObjectVO = null;
         var _loc4_:ShopComponent = null;
         if(!param2)
         {
            _loc3_ = GalaxyModel.worldObjectData.createVObyWOD(param1) as GalaxyWorldObjectVO;
            this._selectedVO = _loc3_;
         }
         if(!this._selectedVO || param1 == -1)
         {
            this.itemPreview.clear();
         }
         else if(this._selectedVO)
         {
            this.itemPreview.resetPreview();
            _loc4_ = this._selectedVO.getComponent(ShopComponent.TYPE) as ShopComponent;
            this.itemPreview.fillPreview(this._selectedVO,_loc4_);
            if(!param2)
            {
               this.itemPreview.fadeInPreview();
            }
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
      
      public function get premiumShopProperties() : GalaxyPremiumShopPanelProperties
      {
         return properties as GalaxyPremiumShopPanelProperties;
      }
      
      public function get selectedVO() : GalaxyWorldObjectVO
      {
         return this._selectedVO;
      }
      
      public function get blockRingMenu() : Boolean
      {
         return true;
      }
      
      public function get panel() : PremiumShopPanel
      {
         return disp as PremiumShopPanel;
      }
   }
}

