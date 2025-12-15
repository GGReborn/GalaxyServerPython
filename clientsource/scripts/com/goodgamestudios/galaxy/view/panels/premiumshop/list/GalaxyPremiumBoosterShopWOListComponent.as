package com.goodgamestudios.galaxy.view.panels.premiumshop.list
{
   import com.goodgamestudios.basic.view.BasicCustomCursor;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.controller.commandVO.booster.C2SBuyPlayerBoosterVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.tooltip.GalaxyTooltipVO;
   import com.goodgamestudios.galaxy.view.helper.WodPicHelper;
   import com.goodgamestudios.galaxy.view.tooltips.GalaxyDynamicElementTooltip;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementFull;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementHeader;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementPlaceHolder;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementRightText;
   import com.goodgamestudios.galaxy.view.tooltips.elements.IDynamicToolTipElement;
   import com.goodgamestudios.galaxy.view.tooltips.properties.GalaxyDynamicElementTooltipProperties;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.BaseDefinitionComponent;
   import com.goodgamestudios.galaxy.world.vo.component.DurationComponent;
   import com.goodgamestudios.galaxy.world.vo.component.ShopComponent;
   import com.goodgamestudios.galaxy.world.vo.component.boostcomponent.BoostComponent;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.BoosterStringComponent;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.StringComponent;
   import com.goodgamestudios.textfield.textfield.vo.TextVO;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.utils.getDefinitionByName;
   
   public class GalaxyPremiumBoosterShopWOListComponent extends PremiumShopWOListComponent
   {
      
      private const ITEMSPERPAGE:int = 12;
      
      private const MAX_WIDTH:int = 100;
      
      private const MAX_HEIGHT:int = 120;
      
      private var _voVector:Vector.<GalaxyWorldObjectVO>;
      
      public function GalaxyPremiumBoosterShopWOListComponent(param1:DisplayObject)
      {
         super(param1);
         this.premiumShopList.mouseEnabled = false;
      }
      
      override protected function getItem(param1:int) : MovieClip
      {
         return this.premiumShopList["i" + param1] as PremiumShopBoosterListItem;
      }
      
      override public function getFilteredShopList() : Vector.<GalaxyWorldObjectVO>
      {
         var _loc1_:Vector.<GalaxyWorldObjectVO> = GalaxyModel.premiumShopData.boosterList;
         this._voVector = _loc1_;
         this._voVector.sort(sortBySortId);
         return _loc1_;
      }
      
      override protected function initItem(param1:MovieClip, param2:GalaxyWorldObjectVO) : void
      {
         var _loc4_:DurationComponent = null;
         super.initItem(param1,param2);
         var _loc3_:PremiumShopBoosterListItem = param1 as PremiumShopBoosterListItem;
         _loc4_ = param2.getComponent(DurationComponent.TYPE) as DurationComponent;
         var _loc5_:BoosterStringComponent = param2.getComponent(StringComponent.TYPE) as BoosterStringComponent;
         _loc3_.buttonMode = _loc3_.useHandCursor = true;
         var _loc6_:ShopComponent = param2.getComponent(ShopComponent.TYPE) as ShopComponent;
         textfieldManager.registerTextField(_loc3_.btn_buy.txt_label,new TextVO(Math.ceil(_loc6_.modifiedCostPremium).toString()));
         _loc3_.mc_contentHolder.mouseChildren = false;
         _loc3_.mc_contentHolder.icon_lock.visible = false;
         _loc3_.btn_buy.mouseChildren = false;
         _loc3_.btn_buy.toolTipText = Constants_XML_Ids.PREMIUMSHOP_BUY;
         if(_loc4_.remainingDurationInSeconds)
         {
            _loc3_.bg.gotoAndStop(2);
         }
         else
         {
            _loc3_.bg.gotoAndStop(1);
         }
         _loc3_.mc_contentHolder.specialOfferLayer.visible = false;
         _loc3_.mc_contentHolder.icon_type.gotoAndStop(_loc5_.iconFrame);
         var _loc7_:BoostComponent = param2.getComponent(BoostComponent.TYPE) as BoostComponent;
         textfieldManager.saveAndSetText(_loc3_.mc_contentHolder.icon_type.valueRotated.txt_value,Constants_XML_Ids.VALUES_ADD_PERCENT_VALUE,[_loc7_.boostValue]);
         (_loc3_.mc_contentHolder.icon_type.iconHolder as emptyMC).replaceIcon(getDefinitionByName(_loc5_.simpleIconClassName) as Class);
         WodPicHelper.addWodPicWithClassName(_loc5_.assetClassName,_loc3_.mc_contentHolder.mc_itemHolder,0,0,0.51);
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         var _loc2_:PremiumShopBoosterListItem = null;
         var _loc3_:int = 0;
         var _loc4_:Object = null;
         if(param1.target is BasicButton && !(param1.target as BasicButton).enabled || param1.target is TextField)
         {
            return;
         }
         super.onClick(param1);
         if(param1.target is ShopPaymentButton)
         {
            _loc2_ = (param1.target as MovieClip).parent as PremiumShopBoosterListItem;
            _loc3_ = int(_loc2_.wodId);
            _loc4_ = {"WID":_loc3_};
            GalaxyModel.smartfoxClient.sendCommandVO(new C2SBuyPlayerBoosterVO(_loc4_));
            itemSelectedSignal.signal(_loc3_);
            return;
         }
         _loc2_ = (param1.target as MovieClip).parent.parent as PremiumShopBoosterListItem;
         if(_loc2_)
         {
            _loc3_ = int(_loc2_.wodId);
            itemSelectedSignal.signal(_loc3_);
         }
      }
      
      override protected function onRollOutItem(param1:MouseEvent) : void
      {
         layoutManager.tooltipManager.hideAdvancedTooltip();
      }
      
      override protected function onRollOverItem(param1:MouseEvent) : void
      {
         if(param1.target is PremiumShopBoosterListItem)
         {
            this.showToolTip(param1.target as MovieClip);
         }
      }
      
      private function showToolTip(param1:MovieClip) : void
      {
         var _loc2_:int = int(param1.name.slice(1));
         var _loc3_:GalaxyWorldObjectVO = itemsOnPage[_loc2_];
         var _loc4_:DurationComponent = _loc3_.getComponent(DurationComponent.TYPE) as DurationComponent;
         var _loc5_:StringComponent = _loc3_.getComponent(StringComponent.TYPE) as StringComponent;
         var _loc6_:BaseDefinitionComponent = _loc3_.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
         var _loc7_:BoostComponent = _loc3_.getComponent(BoostComponent.TYPE) as BoostComponent;
         var _loc8_:ShopComponent = _loc3_.getComponent(ShopComponent.TYPE) as ShopComponent;
         var _loc9_:GalaxyTooltipVO = new GalaxyTooltipVO();
         _loc9_.advancedTooltipID = GalaxyDynamicElementTooltip.NAME;
         _loc9_.cursorStyle = BasicCustomCursor.CURSOR_HAND;
         var _loc10_:Vector.<IDynamicToolTipElement> = new Vector.<IDynamicToolTipElement>();
         _loc10_.push(new DynamicToolTipElementHeader(_loc6_.baseID + Constants_XML_Ids.PREMIUM_BONUS_NAME));
         _loc10_.push(new DynamicToolTipElementRightText(_loc6_.baseID + Constants_XML_Ids.PREMIUM_BONUS_SHORT_INFO,[_loc7_.boostValue]));
         _loc10_.push(new DynamicToolTipElementPlaceHolder());
         _loc10_.push(new DynamicToolTipElementFull(_loc5_.textId + Constants_XML_Ids.PREMIUM_BONUSCATEGORY,null,_loc4_.durationString));
         _loc10_.push(new DynamicToolTipElementFull(Constants_XML_Ids.TERMS_TT_PREMIUM_CURRENCY,null,Math.ceil(_loc8_.modifiedCostPremium),new Icon_Premium()));
         _loc9_.advancedTooltipProperties = new GalaxyDynamicElementTooltipProperties(_loc10_);
         layoutManager.tooltipManager.showAdvancedTooltip(_loc9_,param1);
      }
      
      override protected function get itemsPerPage() : int
      {
         return this.ITEMSPERPAGE;
      }
      
      public function get premiumShopList() : PremiumShopBoosterList
      {
         return disp as PremiumShopBoosterList;
      }
   }
}

