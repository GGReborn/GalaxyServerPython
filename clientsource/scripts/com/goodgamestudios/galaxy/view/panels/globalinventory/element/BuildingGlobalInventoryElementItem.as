package com.goodgamestudios.galaxy.view.panels.globalinventory.element
{
   import com.goodgamestudios.basic.view.BasicCustomCursor;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.factories.GalaxyWorldObjectCreator;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.tooltip.GalaxyTooltipVO;
   import com.goodgamestudios.galaxy.view.helper.WodPicHelper;
   import com.goodgamestudios.galaxy.view.scrollList.IItemRender;
   import com.goodgamestudios.galaxy.view.tooltips.GalaxyDynamicElementTooltip;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementFull;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementHeader;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementRightText;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementSingleText;
   import com.goodgamestudios.galaxy.view.tooltips.elements.IDynamicToolTipElement;
   import com.goodgamestudios.galaxy.view.tooltips.properties.GalaxyDynamicElementTooltipProperties;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.BaseDefinitionComponent;
   import com.goodgamestudios.galaxy.world.vo.component.boostcomponent.BoostComponent;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.StringComponent;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   public class BuildingGlobalInventoryElementItem extends BaseGlobalInventoryElementItem implements IItemRender
   {
      
      public function BuildingGlobalInventoryElementItem()
      {
         super();
      }
      
      override protected function renderContent() : void
      {
         super.renderContent();
         item.icon_lock.visible = false;
         var _loc1_:StringComponent = _inventoryElement.element.getComponent(StringComponent.TYPE) as StringComponent;
         WodPicHelper.addWodPicWithClassName(_loc1_.getPreviewClipClassName,item.icon_layer,0,0,0.5);
         item.icon_layer.filters = [itemGlow];
         var _loc2_:BoostComponent = _inventoryElement.element.getComponent(BoostComponent.TYPE) as BoostComponent;
         textFieldManager.saveAndSetText(item.txt_name,Constants_XML_Ids.VALUES_ADD_PERCENT_VALUE,[_loc2_.boostValue]);
      }
      
      override protected function onClickAvtivatedSlot() : void
      {
         GalaxyModel.globalInventory.dragIsoInventoryObject.signal(_inventoryElement.element);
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
         var _loc6_:BoostComponent = null;
         var _loc1_:GalaxyTooltipVO = new GalaxyTooltipVO();
         _loc1_.advancedTooltipID = GalaxyDynamicElementTooltip.NAME;
         _loc1_.cursorStyle = BasicCustomCursor.CURSOR_HAND;
         var _loc2_:GalaxyWorldObjectVO = _inventoryElement.element;
         var _loc3_:BaseDefinitionComponent = _loc2_.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
         var _loc4_:int = _loc3_.baseID;
         var _loc5_:Vector.<IDynamicToolTipElement> = new Vector.<IDynamicToolTipElement>();
         _loc5_.push(new DynamicToolTipElementHeader(_loc4_ + Constants_XML_Ids.BUILDING_NAME));
         if(GalaxyModel.challengeCupDecoData.isBuildingChallengeCup(_loc2_))
         {
            _loc5_.push(new DynamicToolTipElementSingleText(_loc2_.wodId + Constants_XML_Ids.BUILDING_INFO));
         }
         if(_loc2_.type == GalaxyWorldObjectCreator.TYPE_DECORATION)
         {
            _loc5_.push(new DynamicToolTipElementRightText(Constants_XML_Ids.DECORATION_TT_SHORT_INFO));
            _loc6_ = _loc2_.getComponent(BoostComponent.TYPE) as BoostComponent;
            _loc5_.push(new DynamicToolTipElementFull(Constants_XML_Ids.BUILDMENU_TT_DECORATION_EFFECT_VALUE,[_loc6_.boostValue],null,new Icon_BoosterDeco()));
         }
         else
         {
            _loc5_.push(new DynamicToolTipElementRightText(_loc4_ + Constants_XML_Ids.BUILDING_SHORT_INFO));
         }
         _loc1_.advancedTooltipProperties = new GalaxyDynamicElementTooltipProperties(_loc5_);
         return _loc1_;
      }
      
      override protected function createItemAsset() : MovieClip
      {
         var _loc1_:MovieClip = new MovieClip();
         var _loc2_:StringComponent = _inventoryElement.element.getComponent(StringComponent.TYPE) as StringComponent;
         WodPicHelper.addWodPicWithClassName(_loc2_.getPreviewClipClassName,_loc1_,0,0,0.5);
         _loc1_.filters = [itemGlow];
         return _loc1_;
      }
      
      override protected function getItemName() : String
      {
         var _loc1_:GalaxyWorldObjectVO = _inventoryElement.element;
         var _loc2_:BaseDefinitionComponent = _loc1_.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
         var _loc3_:int = _loc2_.baseID;
         return GalaxyModel.languageData.getTextById(_loc3_ + Constants_XML_Ids.BUILDING_NAME);
      }
   }
}

