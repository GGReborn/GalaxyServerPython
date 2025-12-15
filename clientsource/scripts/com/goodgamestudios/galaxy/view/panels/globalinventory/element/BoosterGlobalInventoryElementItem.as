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
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementFull;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementHeader;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementPlaceHolder;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementRightText;
   import com.goodgamestudios.galaxy.view.tooltips.elements.IDynamicToolTipElement;
   import com.goodgamestudios.galaxy.view.tooltips.properties.GalaxyDynamicElementTooltipProperties;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.BaseDefinitionComponent;
   import com.goodgamestudios.galaxy.world.vo.component.DurationComponent;
   import com.goodgamestudios.galaxy.world.vo.component.boostcomponent.BoostComponent;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.BoosterStringComponent;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.StringComponent;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   public class BoosterGlobalInventoryElementItem extends BaseGlobalInventoryElementItem implements IItemRender
   {
      
      public function BoosterGlobalInventoryElementItem()
      {
         super();
      }
      
      override protected function renderContent() : void
      {
         var _loc4_:String = null;
         var _loc5_:Number = NaN;
         super.renderContent();
         var _loc1_:GalaxyWorldObjectVO = _inventoryElement.element;
         var _loc2_:BoosterStringComponent = _inventoryElement.element.getComponent(StringComponent.TYPE) as BoosterStringComponent;
         WodPicHelper.addWodPicWithClassName(_loc2_.assetClassName,item.icon_layer,0,0,0.51);
         item.icon_lock.visible = false;
         var _loc3_:DurationComponent = _loc1_.getComponent(DurationComponent.TYPE) as DurationComponent;
         if(_loc3_.durationInDays > 0)
         {
            _loc4_ = Constants_XML_Ids.INVENTORY_COPY_ITEM_DURATION_DAYS;
            _loc5_ = _loc3_.durationInDays;
         }
         else
         {
            _loc4_ = Constants_XML_Ids.INVENTORY_COPY_ITEM_DURATION_HOURS;
            _loc5_ = _loc3_.durationInHours;
         }
         textFieldManager.saveAndSetText(item.txt_name,_loc4_,[_loc5_]);
      }
      
      override protected function onClickAvtivatedSlot() : void
      {
         removeClickListener();
         var _loc1_:Object = {"SI":_inventoryElement.index};
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SGlobalInventoryUseItem(_loc1_));
         super.onClickAvtivatedSlot();
      }
      
      override protected function onClickFirstLockedSlot() : void
      {
         super.onClickFirstLockedSlot();
      }
      
      override protected function onClickLockedSlot() : void
      {
         super.onClickLockedSlot();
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
         var _loc2_:DurationComponent = _loc1_.getComponent(DurationComponent.TYPE) as DurationComponent;
         var _loc3_:StringComponent = _loc1_.getComponent(StringComponent.TYPE) as StringComponent;
         var _loc4_:BaseDefinitionComponent = _loc1_.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
         var _loc5_:BoostComponent = _loc1_.getComponent(BoostComponent.TYPE) as BoostComponent;
         var _loc6_:GalaxyTooltipVO = new GalaxyTooltipVO();
         _loc6_.advancedTooltipID = GalaxyDynamicElementTooltip.NAME;
         _loc6_.cursorStyle = BasicCustomCursor.CURSOR_HAND;
         var _loc7_:Vector.<IDynamicToolTipElement> = new Vector.<IDynamicToolTipElement>();
         _loc7_.push(new DynamicToolTipElementHeader(_loc4_.baseID + Constants_XML_Ids.PREMIUM_BONUS_NAME));
         _loc7_.push(new DynamicToolTipElementRightText(_loc4_.baseID + Constants_XML_Ids.PREMIUM_BONUS_SHORT_INFO,[_loc5_.boostValue]));
         _loc7_.push(new DynamicToolTipElementPlaceHolder());
         _loc7_.push(new DynamicToolTipElementFull(_loc3_.textId + Constants_XML_Ids.PREMIUM_BONUSCATEGORY,null,_loc2_.durationString));
         _loc6_.advancedTooltipProperties = new GalaxyDynamicElementTooltipProperties(_loc7_);
         return _loc6_;
      }
      
      override protected function createItemAsset() : MovieClip
      {
         var _loc1_:MovieClip = new MovieClip();
         var _loc2_:GalaxyWorldObjectVO = _inventoryElement.element;
         var _loc3_:BoosterStringComponent = _loc2_.getComponent(StringComponent.TYPE) as BoosterStringComponent;
         WodPicHelper.addWodPicWithClassName(_loc3_.assetClassName,_loc1_,0,0,0.51);
         return _loc1_;
      }
      
      override protected function getItemName() : String
      {
         var _loc1_:GalaxyWorldObjectVO = _inventoryElement.element;
         var _loc2_:BaseDefinitionComponent = _loc1_.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
         var _loc3_:BoostComponent = _loc1_.getComponent(BoostComponent.TYPE) as BoostComponent;
         return GalaxyModel.languageData.getTextById(_loc2_.baseID + Constants_XML_Ids.PREMIUM_BONUS_SHORT_INFO,[String(_loc3_.boostValue)]);
      }
   }
}

