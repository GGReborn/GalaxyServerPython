package com.goodgamestudios.galaxy.view.panels.deco.list
{
   import com.goodgamestudios.basic.view.BasicCustomCursor;
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyWodData;
   import com.goodgamestudios.galaxy.model.components.tooltip.GalaxyTooltipVO;
   import com.goodgamestudios.galaxy.view.dialogs.building.GalaxyBuildingInfoDialog;
   import com.goodgamestudios.galaxy.view.dialogs.worldobject.properties.GalaxyWorldObjectDialogProperties;
   import com.goodgamestudios.galaxy.view.helper.WodPicHelper;
   import com.goodgamestudios.galaxy.view.tooltips.GalaxyBuildingAdvancedTooltip;
   import com.goodgamestudios.galaxy.view.tooltips.elements.IDynamicToolTipElement;
   import com.goodgamestudios.galaxy.view.tooltips.properties.GalaxyBuildingAdvancedTooltipProperties;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.AvailabilityComponent;
   import com.goodgamestudios.galaxy.world.vo.component.BaseDefinitionComponent;
   import com.goodgamestudios.galaxy.world.vo.component.ShopComponent;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.StringComponent;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   
   public class GalaxyDecoShopWOListComponent extends GalaxyDecoWOListComponent
   {
      
      public static const MAX_WIDTH:int = 150;
      
      public static const MAX_HEIGHT:int = 150;
      
      public static const ITEMSPERPAGE:int = 6;
      
      public function GalaxyDecoShopWOListComponent(param1:DisplayObject)
      {
         super(param1);
      }
      
      override public function getFilteredShopList() : Vector.<GalaxyWorldObjectVO>
      {
         var _loc3_:GalaxyWorldObjectVO = null;
         var _loc4_:ShopComponent = null;
         var _loc5_:AvailabilityComponent = null;
         var _loc1_:String = currentCategory.toLowerCase();
         var _loc2_:Vector.<GalaxyWorldObjectVO> = new Vector.<GalaxyWorldObjectVO>();
         if(!GalaxyModel.decoShopData[_loc1_])
         {
            return _loc2_;
         }
         for each(_loc3_ in GalaxyModel.decoShopData[_loc1_])
         {
            _loc4_ = _loc3_.getComponent(ShopComponent.TYPE) as ShopComponent;
            _loc5_ = _loc3_.getComponent(AvailabilityComponent.TYPE) as AvailabilityComponent;
            if(_loc4_.isVisibleInShop() && (!_loc5_.onlyInMainBase || GalaxyModel.stationData.isMainStation && _loc5_.onlyInMainBase))
            {
               _loc2_.push(_loc3_);
            }
         }
         _loc2_.sort(sortShopItems);
         return _loc2_;
      }
      
      override protected function getItem(param1:int) : MovieClip
      {
         return list["i" + param1] as DecoShopPanelItem;
      }
      
      override protected function initItem(param1:MovieClip, param2:GalaxyWorldObjectVO) : void
      {
         var _loc5_:BaseDefinitionComponent = null;
         var _loc6_:int = 0;
         super.initItem(param1,param2);
         param1.buttonMode = param1.useHandCursor = true;
         param1.over.mouseEnabled = false;
         var _loc3_:StringComponent = param2.getComponent(StringComponent.TYPE) as StringComponent;
         WodPicHelper.addWodPicWithClassName(_loc3_.getPreviewClipClassName,param1.mc_contentHolder.mc_content,0,0,0.4);
         param1.btn_info.toolTipText = Constants_XML_Ids.TERMS_TT_INFO;
         param1.btn_info.enableButton = true;
         param1.bg.gotoAndStop(1);
         var _loc4_:ShopComponent = param2.getComponent(ShopComponent.TYPE) as ShopComponent;
         this.resetAmountInfo(param1);
         collectPriceInfo(param1,_loc4_);
         if(!_loc4_.hasUserLevelToBuy)
         {
            param1.mc_contentHolder.icon_lock.visible = true;
         }
         else if(_loc4_.requiredHqRank > GalaxyModel.stationData.hqLevel)
         {
            param1.mc_contentHolder.icon_lock.visible = true;
         }
         else if((param2.type.toUpperCase() == Constants_Basic.BUILDING_CATEGORY_DEFENSE || param2.type.toUpperCase() == Constants_Basic.BUILDING_CATEGORY_BOOSTER) && !GalaxyModel.researchData.isItemResearched(param2.type.toUpperCase(),param2.wodId))
         {
            param1.mc_contentHolder.icon_lock.visible = true;
         }
         else if(GalaxyModel.tutorialData.active && param2.wodId != GalaxyModel.tutorialData.currentStep.toCreateElementWodId)
         {
            param1.mc_contentHolder.icon_lock.visible = true;
         }
         else
         {
            this.fillAmountInfo(param1,param2);
            _loc5_ = param2.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
            _loc6_ = _loc5_.baseID;
            param1.mc_contentHolder.icon_lock.visible = false;
         }
         if(GalaxyModel.tutorialData.active)
         {
            param1.btn_info.enableButton = false;
            param1.btn_info.toolTipText = Constants_XML_Ids.TUTORIAL_TT_FOLLOW_INSTRUCTIONS;
         }
         if(param2.type.toUpperCase() == Constants_Basic.BUILDING_CATEGORY_DECO && Math.ceil(_loc4_.modifiedCostPremium) > 0)
         {
            param1.bg.gotoAndStop(2);
         }
         param1.bg.mouseChildren = false;
      }
      
      override protected function fillAmountInfo(param1:MovieClip, param2:GalaxyWorldObjectVO) : void
      {
         var _loc5_:int = 0;
         var _loc3_:BaseDefinitionComponent = param2.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
         var _loc4_:int = GalaxyModel.stationData.getBuildingAmountInStationByBaseID(_loc3_.baseID);
         if(_loc3_.isBuildingLimited(GalaxyModel.stationData.hqWodID))
         {
            _loc5_ = _loc3_.getMaxBuildings(GalaxyModel.stationData.hqWodID);
            textfieldManager.setText(param1.mc_contentHolder.amount.txt_amount,_loc4_ + "/" + _loc5_);
            param1.mc_contentHolder.amount.visible = true;
         }
      }
      
      private function resetAmountInfo(param1:MovieClip) : void
      {
         param1.mc_contentHolder.amount.visible = false;
         textfieldManager.setText(param1.mc_contentHolder.amount.txt_amount,"");
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         var _loc2_:GalaxyWorldObjectVO = null;
         var _loc4_:DecoShopPanelItem = null;
         super.onClick(param1);
         if(param1.target is BasicButton && !(param1.target as BasicButton).enabled)
         {
            return;
         }
         var _loc3_:MovieClip = param1.target as MovieClip;
         switch(param1.target)
         {
            case this.decoShopList.i0.btn_info:
            case this.decoShopList.i1.btn_info:
            case this.decoShopList.i2.btn_info:
            case this.decoShopList.i3.btn_info:
            case this.decoShopList.i4.btn_info:
            case this.decoShopList.i5.btn_info:
               _loc4_ = _loc3_.parent as DecoShopPanelItem;
               _loc2_ = GalaxyModel.worldObjectData.createVObyWodIdAndNode(GalaxyWodData.WODS,_loc4_.wodId) as GalaxyWorldObjectVO;
               layoutManager.showDialog(GalaxyBuildingInfoDialog.NAME,new GalaxyWorldObjectDialogProperties(_loc2_));
               break;
            case this.decoShopList.i0:
            case this.decoShopList.i1:
            case this.decoShopList.i2:
            case this.decoShopList.i3:
            case this.decoShopList.i4:
            case this.decoShopList.i5:
               if(Boolean((_loc3_ as DecoShopPanelItem).mc_contentHolder) && (_loc3_ as DecoShopPanelItem).mc_contentHolder.icon_lock.visible != true)
               {
                  onSelectShopItemSignal.signal([param1.target.wodId,param1.target as DecoShopPanelItem]);
               }
         }
      }
      
      override public function onRemoveDragItem() : void
      {
         super.onRemoveDragItem();
         this.decoShopList.i5.bg.alpha = 1;
      }
      
      override protected function get maxWidth() : int
      {
         return MAX_WIDTH;
      }
      
      override protected function get maxHeight() : int
      {
         return MAX_HEIGHT;
      }
      
      override protected function get itemsPerPage() : int
      {
         return ITEMSPERPAGE;
      }
      
      protected function get decoShopList() : GalaxyDecoShopList
      {
         return disp as GalaxyDecoShopList;
      }
      
      override protected function onRollOutItem(param1:MouseEvent) : void
      {
         super.onRollOutItem(param1);
         layoutManager.tooltipManager.hideAdvancedTooltip();
      }
      
      override protected function onRollOverItem(param1:MouseEvent) : void
      {
         var _loc2_:MovieClip = null;
         var _loc3_:int = 0;
         var _loc4_:GalaxyTooltipVO = null;
         super.onRollOverItem(param1);
         if(param1.target is DecoShopPanelItem)
         {
            _loc2_ = param1.target as MovieClip;
            _loc3_ = int(_loc2_.wodId);
            _loc4_ = new GalaxyTooltipVO();
            _loc4_.advancedTooltipID = GalaxyBuildingAdvancedTooltip.NAME;
            _loc4_.cursorStyle = BasicCustomCursor.CURSOR_HAND;
            _loc4_.staticOffset = new Point(-_loc2_.width / 2,-200);
            _loc4_.advancedTooltipProperties = new GalaxyBuildingAdvancedTooltipProperties(_loc3_,new Vector.<IDynamicToolTipElement>());
            layoutManager.tooltipManager.showAdvancedTooltip(_loc4_,_loc2_);
         }
      }
   }
}

