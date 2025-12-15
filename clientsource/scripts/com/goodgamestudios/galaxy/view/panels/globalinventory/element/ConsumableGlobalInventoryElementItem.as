package com.goodgamestudios.galaxy.view.panels.globalinventory.element
{
   import com.goodgamestudios.basic.view.BasicCustomCursor;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.controller.commandVO.globalinventory.C2SGlobalInventoryUseItem;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.tooltip.GalaxyTooltipVO;
   import com.goodgamestudios.galaxy.view.helper.WodPicHelper;
   import com.goodgamestudios.galaxy.view.scrollList.IItemRender;
   import com.goodgamestudios.galaxy.view.tooltips.GalaxyDynamicElementTooltip;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementHeader;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementPlaceHolder;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementRightText;
   import com.goodgamestudios.galaxy.view.tooltips.elements.IDynamicToolTipElement;
   import com.goodgamestudios.galaxy.view.tooltips.properties.GalaxyDynamicElementTooltipProperties;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.DurationComponent;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   public class ConsumableGlobalInventoryElementItem extends BaseGlobalInventoryElementItem implements IItemRender
   {
      
      public function ConsumableGlobalInventoryElementItem()
      {
         super();
      }
      
      override protected function renderContent() : void
      {
         var _loc3_:String = null;
         var _loc4_:Number = NaN;
         super.renderContent();
         item.icon_lock.visible = false;
         var _loc1_:GalaxyWorldObjectVO = _inventoryElement.element;
         (item.icon_layer as GoodgameMovieClip).clear();
         WodPicHelper.addWodPicWithClassName(_loc1_.type + "_" + _loc1_.name + "_" + _loc1_.wodId,item.icon_layer,0,0,2.5,true);
         item.icon_layer.filters = [itemGlow];
         item.icon_lock.visible = false;
         var _loc2_:DurationComponent = _loc1_.getComponent(DurationComponent.TYPE) as DurationComponent;
         if(_loc2_.durationInDays > 2)
         {
            _loc3_ = Constants_XML_Ids.INVENTORY_COPY_ITEM_DURATION_DAYS;
            _loc4_ = _loc2_.durationInDays;
         }
         else
         {
            _loc3_ = Constants_XML_Ids.INVENTORY_COPY_ITEM_DURATION_HOURS;
            _loc4_ = _loc2_.durationInHours;
         }
         textFieldManager.saveAndSetText(item.txt_name,_loc3_,[_loc4_]);
      }
      
      override protected function onClickAvtivatedSlot() : void
      {
         removeClickListener();
         var _loc1_:Object = {"SI":_inventoryElement.index};
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SGlobalInventoryUseItem(_loc1_));
      }
      
      override protected function onRollOut(param1:MouseEvent) : void
      {
         layoutManager.tooltipManager.hideAdvancedTooltip();
      }
      
      override protected function onRollOverAcvtivatedSlot() : void
      {
         var _loc1_:GalaxyTooltipVO = this.createBasicToolTipVO();
         layoutManager.tooltipManager.showAdvancedTooltip(_loc1_,_disp);
      }
      
      override protected function onRollOverLockedSlot() : void
      {
         var _loc1_:GalaxyTooltipVO = this.createBasicToolTipVO();
         (_loc1_.advancedTooltipProperties as GalaxyDynamicElementTooltipProperties).elements.push(new DynamicToolTipElementRightText(Constants_XML_Ids.INVENTORY_TT_SLOT_LOCKED));
         layoutManager.tooltipManager.showAdvancedTooltip(_loc1_,_disp);
      }
      
      private function createBasicToolTipVO() : GalaxyTooltipVO
      {
         var _loc1_:GalaxyWorldObjectVO = _inventoryElement.element;
         var _loc2_:GalaxyTooltipVO = new GalaxyTooltipVO();
         _loc2_.advancedTooltipID = GalaxyDynamicElementTooltip.NAME;
         _loc2_.cursorStyle = BasicCustomCursor.CURSOR_HAND;
         var _loc3_:Vector.<IDynamicToolTipElement> = new Vector.<IDynamicToolTipElement>();
         _loc3_.push(new DynamicToolTipElementHeader(_loc1_.wodId + Constants_XML_Ids.PREMIUMSHOP_GENERAL_NAME));
         _loc3_.push(new DynamicToolTipElementRightText(_loc1_.wodId + Constants_XML_Ids.PREMIUMSHOP_GENERAL_SHORT_INFO));
         _loc3_.push(new DynamicToolTipElementPlaceHolder());
         _loc2_.advancedTooltipProperties = new GalaxyDynamicElementTooltipProperties(_loc3_);
         return _loc2_;
      }
      
      override protected function createItemAsset() : MovieClip
      {
         var _loc1_:GoodgameMovieClip = new GoodgameMovieClip();
         (_loc1_ as GoodgameMovieClip).clear();
         var _loc2_:GalaxyWorldObjectVO = _inventoryElement.element;
         WodPicHelper.addWodPicWithClassName(_loc2_.type + "_" + _loc2_.name + "_" + _loc2_.wodId,_loc1_,0,0,3,true);
         _loc1_.filters = [itemGlow];
         return _loc1_ as MovieClip;
      }
      
      override protected function getItemName() : String
      {
         var _loc1_:GalaxyWorldObjectVO = _inventoryElement.element;
         return GalaxyModel.languageData.getTextById(_loc1_.wodId + Constants_XML_Ids.PREMIUMSHOP_GENERAL_NAME);
      }
   }
}

