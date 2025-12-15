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
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementRightText;
   import com.goodgamestudios.galaxy.view.tooltips.elements.IDynamicToolTipElement;
   import com.goodgamestudios.galaxy.view.tooltips.properties.GalaxyDynamicElementTooltipProperties;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.AmmoPackageComponent;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.AmmoPackageStringComponent;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.StringComponent;
   import com.goodgamestudios.textfield.textfield.vo.LocalizationVO;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   public class AmmoPackageGlobalInventoryElementItem extends BaseGlobalInventoryElementItem implements IItemRender
   {
      
      public function AmmoPackageGlobalInventoryElementItem()
      {
         super();
      }
      
      override protected function renderContent() : void
      {
         super.renderContent();
         item.icon_lock.visible = false;
         var _loc1_:GalaxyWorldObjectVO = _inventoryElement.element;
         (item.icon_layer as GoodgameMovieClip).clear();
         var _loc2_:AmmoPackageStringComponent = _loc1_.getComponent(StringComponent.TYPE) as AmmoPackageStringComponent;
         WodPicHelper.addWodPicWithClassName(_loc2_.className,item.icon_layer,0,0,0.6,false);
         item.icon_layer.filters = [itemGlow];
         item.icon_lock.visible = false;
         textFieldManager.registerTextField(item.txt_name,new LocalizationVO(this.getItemName()));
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
         var _loc1_:GalaxyWorldObjectVO = _inventoryElement.element;
         var _loc2_:GalaxyTooltipVO = new GalaxyTooltipVO();
         _loc2_.advancedTooltipID = GalaxyDynamicElementTooltip.NAME;
         _loc2_.cursorStyle = BasicCustomCursor.CURSOR_HAND;
         var _loc3_:Vector.<IDynamicToolTipElement> = new Vector.<IDynamicToolTipElement>();
         _loc3_.push(new DynamicToolTipElementHeader(this.getItemName()));
         var _loc4_:AmmoPackageComponent = _loc1_.getComponent(AmmoPackageComponent.TYPE) as AmmoPackageComponent;
         _loc3_.push(new DynamicToolTipElementFull(Constants_XML_Ids.TERMS_TT_AMMO_SHOTS,null,_loc4_.count,new Icon_Ammo()));
         _loc2_.advancedTooltipProperties = new GalaxyDynamicElementTooltipProperties(_loc3_);
         return _loc2_;
      }
      
      override protected function onClickAvtivatedSlot() : void
      {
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
         var _loc3_:AmmoPackageStringComponent = _loc2_.getComponent(StringComponent.TYPE) as AmmoPackageStringComponent;
         WodPicHelper.addWodPicWithClassName(_loc3_.className,_loc1_,0,0,0.8,true);
         _loc1_.filters = [itemGlow];
         return _loc1_ as MovieClip;
      }
      
      override protected function getItemName() : String
      {
         var _loc1_:GalaxyWorldObjectVO = _inventoryElement.element;
         var _loc2_:AmmoPackageComponent = _loc1_.getComponent(AmmoPackageComponent.TYPE) as AmmoPackageComponent;
         return _loc2_.ammunitionBaseID + Constants_XML_Ids.AMMO_NAME;
      }
   }
}

