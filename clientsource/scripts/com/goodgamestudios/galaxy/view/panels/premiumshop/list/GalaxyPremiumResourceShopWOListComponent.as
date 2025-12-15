package com.goodgamestudios.galaxy.view.panels.premiumshop.list
{
   import com.goodgamestudios.basic.view.BasicCustomCursor;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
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
   import com.goodgamestudios.galaxy.world.vo.component.ResourceGainComponent;
   import com.goodgamestudios.galaxy.world.vo.component.ShopComponent;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.ResourcePackageStringComponent;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.StringComponent;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   
   public class GalaxyPremiumResourceShopWOListComponent extends GalaxyPremiumConsumableShopWOListComponent
   {
      
      public function GalaxyPremiumResourceShopWOListComponent(param1:DisplayObject)
      {
         super(param1);
      }
      
      override public function getFilteredShopList() : Vector.<GalaxyWorldObjectVO>
      {
         var _loc1_:Vector.<GalaxyWorldObjectVO> = null;
         var _loc2_:GalaxyWorldObjectVO = null;
         var _loc3_:ShopComponent = null;
         _loc1_ = new Vector.<GalaxyWorldObjectVO>();
         for each(_loc2_ in GalaxyModel.premiumShopData.resourcesList)
         {
            _loc3_ = _loc2_.getComponent(ShopComponent.TYPE) as ShopComponent;
            if(_loc3_.isVisibleInShop())
            {
               if(GalaxyModel.tutorialData.active && _loc2_.name == "All")
               {
                  _loc1_.push(_loc2_);
               }
               else
               {
                  _loc1_.push(_loc2_);
               }
            }
         }
         _loc1_.sort(sortBySortId);
         return _loc1_;
      }
      
      override protected function initItem(param1:MovieClip, param2:GalaxyWorldObjectVO) : void
      {
         super.initItem(param1,param2);
         param1.btn_buy.enableButton = !GalaxyModel.tutorialData.active;
      }
      
      override protected function createAsset(param1:GalaxyWorldObjectVO, param2:MovieClip) : MovieClip
      {
         var _loc3_:ResourcePackageStringComponent = param1.getComponent(StringComponent.TYPE) as ResourcePackageStringComponent;
         return WodPicHelper.addWodPicWithClassName(_loc3_.className,param2,0,0,0.8,true);
      }
      
      override protected function showToolTip(param1:MovieClip) : void
      {
         var _loc2_:int = int(param1.name.slice(1));
         var _loc3_:GalaxyWorldObjectVO = itemsOnPage[_loc2_];
         var _loc4_:ResourceGainComponent = _loc3_.getComponent(ResourceGainComponent.TYPE) as ResourceGainComponent;
         var _loc5_:ShopComponent = _loc3_.getComponent(ShopComponent.TYPE) as ShopComponent;
         var _loc6_:int = GalaxyModel.globalInventory.getInventoryAmountByWodId(_loc3_.wodId);
         var _loc7_:GalaxyTooltipVO = new GalaxyTooltipVO();
         _loc7_.advancedTooltipID = GalaxyDynamicElementTooltip.NAME;
         _loc7_.cursorStyle = BasicCustomCursor.CURSOR_HAND;
         var _loc8_:Vector.<IDynamicToolTipElement> = new Vector.<IDynamicToolTipElement>();
         var _loc9_:ResourcePackageStringComponent = _loc3_.getComponent(StringComponent.TYPE) as ResourcePackageStringComponent;
         _loc8_.push(new DynamicToolTipElementHeader(_loc9_.nameText));
         _loc8_.push(new DynamicToolTipElementRightText(_loc9_.infoText));
         _loc8_.push(new DynamicToolTipElementPlaceHolder());
         if(_loc4_.gainTitan > 0)
         {
            _loc8_.push(new DynamicToolTipElementFull(Constants_XML_Ids.TERMS_RESOURCE_TITAN,null,_loc4_.gainTitan,new Icon_Titan()));
         }
         if(_loc4_.gainSilicon > 0)
         {
            _loc8_.push(new DynamicToolTipElementFull(Constants_XML_Ids.TERMS_RESOURCE_SILICON,null,_loc4_.gainSilicon,new Icon_Silicon()));
         }
         if(_loc4_.gainEnergy > 0)
         {
            _loc8_.push(new DynamicToolTipElementFull(Constants_XML_Ids.TERMS_RESOURCE_ENERGY,null,_loc4_.gainEnergy,new Icon_Energy()));
         }
         _loc8_.push(new DynamicToolTipElementFull(Constants_XML_Ids.TERMS_TT_TOTAL_ELEMENT_PROPERTY,null,_loc6_));
         _loc8_.push(new DynamicToolTipElementFull(Constants_XML_Ids.TERMS_TT_PREMIUM_CURRENCY,null,Math.ceil(_loc5_.modifiedCostPremium),new Icon_Premium()));
         _loc7_.advancedTooltipProperties = new GalaxyDynamicElementTooltipProperties(_loc8_);
         layoutManager.tooltipManager.showAdvancedTooltip(_loc7_,param1);
      }
   }
}

