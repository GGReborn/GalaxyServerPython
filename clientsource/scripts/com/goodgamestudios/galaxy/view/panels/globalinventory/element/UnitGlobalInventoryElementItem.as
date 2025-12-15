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
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementRightText;
   import com.goodgamestudios.galaxy.view.tooltips.elements.IDynamicToolTipElement;
   import com.goodgamestudios.galaxy.view.tooltips.properties.GalaxyDynamicElementTooltipProperties;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.BaseDefinitionComponent;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   public class UnitGlobalInventoryElementItem extends BaseGlobalInventoryElementItem implements IItemRender
   {
      
      public function UnitGlobalInventoryElementItem()
      {
         super();
      }
      
      override protected function renderContent() : void
      {
         super.renderContent();
         item.icon_lock.visible = false;
         var _loc1_:GalaxyWorldObjectVO = _inventoryElement.element;
         (item.icon_layer as GoodgameMovieClip).clear();
         var _loc2_:* = _loc1_.name + "_" + _loc1_.type + "_Preview";
         WodPicHelper.addWodPicWithClassName(_loc2_,item.icon_layer,0,0,0.4);
         item.icon_layer.filters = [itemGlow];
         item.icon_lock.visible = false;
         textFieldManager.saveAndSetText(item.txt_name,this.getItemName());
         setAmountText();
      }
      
      override protected function onRollOut(param1:MouseEvent) : void
      {
         layoutManager.tooltipManager.hideAdvancedTooltip();
      }
      
      override protected function onRollOverAcvtivatedSlot() : void
      {
         var _loc1_:GalaxyTooltipVO = this.createBasicTooltipVO();
         layoutManager.tooltipManager.showAdvancedTooltip(_loc1_,_disp);
      }
      
      override protected function onRollOverLockedSlot() : void
      {
         var _loc1_:GalaxyTooltipVO = this.createBasicTooltipVO();
         (_loc1_.advancedTooltipProperties as GalaxyDynamicElementTooltipProperties).elements.push(new DynamicToolTipElementRightText(Constants_XML_Ids.INVENTORY_TT_SLOT_LOCKED));
         layoutManager.tooltipManager.showAdvancedTooltip(_loc1_,_disp);
      }
      
      private function createBasicTooltipVO() : GalaxyTooltipVO
      {
         var _loc1_:GalaxyTooltipVO = new GalaxyTooltipVO();
         _loc1_.advancedTooltipID = GalaxyDynamicElementTooltip.NAME;
         _loc1_.cursorStyle = BasicCustomCursor.CURSOR_HAND;
         var _loc2_:GalaxyWorldObjectVO = _inventoryElement.element;
         var _loc3_:BaseDefinitionComponent = _loc2_.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
         var _loc4_:int = _loc3_.baseID;
         var _loc5_:Vector.<IDynamicToolTipElement> = new Vector.<IDynamicToolTipElement>();
         _loc5_.push(new DynamicToolTipElementHeader(_loc4_ + Constants_XML_Ids.UNIT_NAME));
         _loc5_.push(new DynamicToolTipElementRightText(_loc4_ + Constants_XML_Ids.UNIT_SHORT_INFO));
         _loc1_.advancedTooltipProperties = new GalaxyDynamicElementTooltipProperties(_loc5_);
         return _loc1_;
      }
      
      override protected function onClickLockedSlot() : void
      {
         super.onClickLockedSlot();
      }
      
      override protected function onClickAvtivatedSlot() : void
      {
         removeClickListener();
         this.sendUseItemCommand();
      }
      
      private function sendUseItemCommand() : void
      {
         var _loc1_:Object = {"SI":_inventoryElement.index};
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SGlobalInventoryUseItem(_loc1_));
      }
      
      override protected function createItemAsset() : MovieClip
      {
         var _loc1_:GoodgameMovieClip = new GoodgameMovieClip();
         var _loc2_:GalaxyWorldObjectVO = _inventoryElement.element;
         _loc1_.clear();
         var _loc3_:* = _loc2_.name + "_" + _loc2_.type + "_Preview";
         WodPicHelper.addWodPicWithClassName(_loc3_,_loc1_,0,0,0.4);
         _loc1_.filters = [itemGlow];
         return _loc1_ as MovieClip;
      }
      
      override protected function getItemName() : String
      {
         var _loc1_:GalaxyWorldObjectVO = _inventoryElement.element;
         var _loc2_:BaseDefinitionComponent = _loc1_.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
         return _loc2_.baseID + Constants_XML_Ids.UNIT_NAME;
      }
   }
}

