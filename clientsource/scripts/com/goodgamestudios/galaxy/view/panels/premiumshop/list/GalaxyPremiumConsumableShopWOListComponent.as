package com.goodgamestudios.galaxy.view.panels.premiumshop.list
{
   import com.goodgamestudios.basic.view.BasicCustomCursor;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.controller.commandVO.shop.C2SBuyInventoryItemVO;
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
   import com.goodgamestudios.galaxy.world.vo.component.ShopComponent;
   import com.goodgamestudios.textfield.textfield.vo.TextVO;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   
   public class GalaxyPremiumConsumableShopWOListComponent extends PremiumShopWOListComponent
   {
      
      public static const ITEMSPERPAGE:int = 12;
      
      protected static const itemGlow:GlowFilter = new GlowFilter(0,1,5,5,1);
      
      private const MAX_WIDTH:int = 80;
      
      private const MAX_HEIGHT:int = 90;
      
      public function GalaxyPremiumConsumableShopWOListComponent(param1:DisplayObject)
      {
         super(param1);
         this.shopList.mouseEnabled = false;
      }
      
      override public function addEventsOnInit() : void
      {
         super.addEventsOnInit();
         GalaxyModel.globalInventory.slotListChanged.add(fillItemsByGroup);
      }
      
      override public function removeEventsOnDestroy() : void
      {
         super.removeEventsOnDestroy();
         GalaxyModel.globalInventory.slotListChanged.remove(fillItemsByGroup);
      }
      
      override protected function getItem(param1:int) : MovieClip
      {
         return this.shopList["i" + param1] as PremiumShopConsumableListItem;
      }
      
      override public function getFilteredShopList() : Vector.<GalaxyWorldObjectVO>
      {
         return GalaxyModel.premiumShopData.consumablesList;
      }
      
      override protected function initItem(param1:MovieClip, param2:GalaxyWorldObjectVO) : void
      {
         super.initItem(param1,param2);
         var _loc3_:PremiumShopConsumableListItem = param1 as PremiumShopConsumableListItem;
         _loc3_.mc_contentHolder.icon_lock.visible = false;
         _loc3_.mc_contentHolder.mouseChildren = false;
         (_loc3_.mc_contentHolder.mc_itemHolder as GoodgameMovieClip).clear();
         this.createAsset(param2,_loc3_.mc_contentHolder.mc_itemHolder).filters = [itemGlow];
         this.fillAmountInfo(param1,param2);
         _loc3_.buttonMode = _loc3_.useHandCursor = true;
         _loc3_.mc_contentHolder.specialOfferLayer.visible = false;
      }
      
      protected function createAsset(param1:GalaxyWorldObjectVO, param2:MovieClip) : MovieClip
      {
         return WodPicHelper.addWodPicWithClassName(param1.type + "_" + param1.name + "_" + param1.wodId,param2,0,0,3,true);
      }
      
      override protected function fillAmountInfo(param1:MovieClip, param2:GalaxyWorldObjectVO) : void
      {
         var _loc3_:ShopComponent = param2.getComponent(ShopComponent.TYPE) as ShopComponent;
         textfieldManager.registerTextField(param1.btn_buy.txt_label,new TextVO(Math.ceil(_loc3_.modifiedCostPremium).toString()));
         param1.btn_buy.toolTipText = Constants_XML_Ids.PREMIUMSHOP_BUY;
      }
      
      protected function showToolTip(param1:MovieClip) : void
      {
         var _loc2_:int = int(param1.name.slice(1));
         var _loc3_:GalaxyWorldObjectVO = itemsOnPage[_loc2_];
         var _loc4_:ShopComponent = _loc3_.getComponent(ShopComponent.TYPE) as ShopComponent;
         var _loc5_:int = GalaxyModel.globalInventory.getInventoryAmountByWodId(_loc3_.wodId);
         var _loc6_:GalaxyTooltipVO = new GalaxyTooltipVO();
         _loc6_.advancedTooltipID = GalaxyDynamicElementTooltip.NAME;
         _loc6_.cursorStyle = BasicCustomCursor.CURSOR_HAND;
         var _loc7_:Vector.<IDynamicToolTipElement> = new Vector.<IDynamicToolTipElement>();
         _loc7_.push(new DynamicToolTipElementHeader(_loc3_.wodId + Constants_XML_Ids.PREMIUMSHOP_GENERAL_NAME));
         _loc7_.push(new DynamicToolTipElementRightText(_loc3_.wodId + Constants_XML_Ids.PREMIUMSHOP_GENERAL_SHORT_INFO));
         _loc7_.push(new DynamicToolTipElementPlaceHolder());
         _loc7_.push(new DynamicToolTipElementFull(Constants_XML_Ids.TERMS_TT_TOTAL_ELEMENT_PROPERTY,null,_loc5_));
         _loc7_.push(new DynamicToolTipElementFull(Constants_XML_Ids.TERMS_TT_PREMIUM_CURRENCY,null,Math.ceil(_loc4_.modifiedCostPremium),new Icon_Premium()));
         _loc6_.advancedTooltipProperties = new GalaxyDynamicElementTooltipProperties(_loc7_);
         layoutManager.tooltipManager.showAdvancedTooltip(_loc6_,param1);
      }
      
      override protected function onRollOutItem(param1:MouseEvent) : void
      {
         layoutManager.tooltipManager.hideAdvancedTooltip();
      }
      
      override protected function onRollOverItem(param1:MouseEvent) : void
      {
         if(param1.target is PremiumShopConsumableListItem)
         {
            this.showToolTip(param1.target as MovieClip);
         }
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         var _loc2_:PremiumShopConsumableListItem = null;
         var _loc3_:int = 0;
         var _loc4_:Object = null;
         if(param1.target is BasicButton && !(param1.target as BasicButton).enabled || param1.target is TextField)
         {
            return;
         }
         super.onClick(param1);
         if(param1.target is ShopPaymentButton)
         {
            _loc2_ = (param1.target as MovieClip).parent as PremiumShopConsumableListItem;
            _loc3_ = int(_loc2_.wodId);
            itemSelectedSignal.signal(_loc3_);
            _loc4_ = {"WID":_loc3_};
            GalaxyModel.smartfoxClient.sendCommandVO(new C2SBuyInventoryItemVO(_loc4_));
         }
         else
         {
            _loc2_ = (param1.target as MovieClip).parent.parent as PremiumShopConsumableListItem;
            if(_loc2_)
            {
               _loc3_ = int(_loc2_.wodId);
               itemSelectedSignal.signal(_loc3_);
            }
         }
      }
      
      override protected function get maxWidth() : int
      {
         return this.MAX_WIDTH;
      }
      
      override protected function get maxHeight() : int
      {
         return this.MAX_HEIGHT;
      }
      
      override protected function get itemsPerPage() : int
      {
         return ITEMSPERPAGE;
      }
      
      public function get shopList() : PremiumShopConsumableList
      {
         return disp as PremiumShopConsumableList;
      }
   }
}

