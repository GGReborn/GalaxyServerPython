package com.goodgamestudios.galaxy.view.panels.globalinventory.element
{
   import com.goodgamestudios.basic.view.BasicCustomCursor;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.enums.bools.TutorialArrowFlipEnum;
   import com.goodgamestudios.galaxy.constants.enums.bools.TutorialArrowMirrowEnum;
   import com.goodgamestudios.galaxy.controller.commandVO.globalinventory.C2SGlobalInventoryUseItem;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.tooltip.GalaxyTooltipVO;
   import com.goodgamestudios.galaxy.view.dialogs.premiumshop.GalaxyNotEnoughStorageCapasityDialog;
   import com.goodgamestudios.galaxy.view.dialogs.properties.GalaxyNotEnoughStorageCapasityDialogProperties;
   import com.goodgamestudios.galaxy.view.helper.WodPicHelper;
   import com.goodgamestudios.galaxy.view.panels.globalinventory.GalaxyGlobalInventoryPanel;
   import com.goodgamestudios.galaxy.view.scrollList.IItemRender;
   import com.goodgamestudios.galaxy.view.tooltips.GalaxyDynamicElementTooltip;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementFull;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementHeader;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementPlaceHolder;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementRightText;
   import com.goodgamestudios.galaxy.view.tooltips.elements.IDynamicToolTipElement;
   import com.goodgamestudios.galaxy.view.tooltips.properties.GalaxyDynamicElementTooltipProperties;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.ResourceGainComponent;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.ResourcePackageStringComponent;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.StringComponent;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   public class ResourcePackageGlobalInventoryElementItem extends BaseGlobalInventoryElementItem implements IItemRender
   {
      
      public function ResourcePackageGlobalInventoryElementItem()
      {
         super();
      }
      
      override protected function renderContent() : void
      {
         super.renderContent();
         item.icon_lock.visible = false;
         var _loc1_:GalaxyWorldObjectVO = _inventoryElement.element;
         (item.icon_layer as GoodgameMovieClip).clear();
         var _loc2_:ResourcePackageStringComponent = _loc1_.getComponent(StringComponent.TYPE) as ResourcePackageStringComponent;
         WodPicHelper.addWodPicWithClassName(_loc2_.className,item.icon_layer,0,0,0.8,true);
         item.icon_layer.filters = [itemGlow];
         item.icon_lock.visible = false;
         var _loc3_:ResourceGainComponent = _loc1_.getComponent(ResourceGainComponent.TYPE) as ResourceGainComponent;
         var _loc4_:String = _loc3_.size.toLocaleLowerCase();
         textFieldManager.saveAndSetText(item.txt_name,Constants_XML_Ids.INVENTORY_COPY_ITEM_PACK + _loc4_);
         if(GalaxyModel.tutorialData.active && layoutManager.getPanel(GalaxyGlobalInventoryPanel.NAME).isVisible())
         {
            layoutManager.tutorialLayoutElementsManager.addTutorialArrow(item.icon_layer,TutorialArrowMirrowEnum.DontUse,TutorialArrowFlipEnum.DontUse,-30,-20);
            layoutManager.tutorialLayoutElementsManager.spotOnElement(item.icon_layer);
         }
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
         var _loc2_:ResourceGainComponent = _loc1_.getComponent(ResourceGainComponent.TYPE) as ResourceGainComponent;
         var _loc3_:GalaxyTooltipVO = new GalaxyTooltipVO();
         _loc3_.advancedTooltipID = GalaxyDynamicElementTooltip.NAME;
         _loc3_.cursorStyle = BasicCustomCursor.CURSOR_HAND;
         var _loc4_:Vector.<IDynamicToolTipElement> = new Vector.<IDynamicToolTipElement>();
         var _loc5_:ResourcePackageStringComponent = _loc1_.getComponent(StringComponent.TYPE) as ResourcePackageStringComponent;
         _loc4_.push(new DynamicToolTipElementHeader(_loc5_.nameText));
         _loc4_.push(new DynamicToolTipElementRightText(_loc5_.infoText));
         _loc4_.push(new DynamicToolTipElementPlaceHolder());
         if(_loc2_.gainTitan > 0)
         {
            _loc4_.push(new DynamicToolTipElementFull(Constants_XML_Ids.TERMS_RESOURCE_TITAN,null,_loc2_.gainTitan,new Icon_Titan()));
         }
         if(_loc2_.gainSilicon > 0)
         {
            _loc4_.push(new DynamicToolTipElementFull(Constants_XML_Ids.TERMS_RESOURCE_SILICON,null,_loc2_.gainSilicon,new Icon_Silicon()));
         }
         if(_loc2_.gainEnergy > 0)
         {
            _loc4_.push(new DynamicToolTipElementFull(Constants_XML_Ids.TERMS_RESOURCE_ENERGY,null,_loc2_.gainEnergy,new Icon_Energy()));
         }
         _loc3_.advancedTooltipProperties = new GalaxyDynamicElementTooltipProperties(_loc4_);
         return _loc3_;
      }
      
      override protected function onClickAvtivatedSlot() : void
      {
         var _loc1_:ResourceGainComponent = null;
         if(GalaxyModel.stationData.stationResource.hasEnoughCapacityToUseResourcePackage(_inventoryElement.element))
         {
            removeClickListener();
            this.sendUseItemCommand();
         }
         else
         {
            _loc1_ = _inventoryElement.element.getComponent(ResourceGainComponent.TYPE) as ResourceGainComponent;
            layoutManager.showDialog(GalaxyNotEnoughStorageCapasityDialog.NAME,new GalaxyNotEnoughStorageCapasityDialogProperties(_loc1_,this.sendUseItemCommand));
         }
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
         var _loc3_:ResourcePackageStringComponent = _loc2_.getComponent(StringComponent.TYPE) as ResourcePackageStringComponent;
         WodPicHelper.addWodPicWithClassName(_loc3_.className,_loc1_,0,0,0.8,true);
         _loc1_.filters = [itemGlow];
         return _loc1_ as MovieClip;
      }
      
      override protected function getItemName() : String
      {
         var _loc1_:GalaxyWorldObjectVO = _inventoryElement.element;
         var _loc2_:ResourcePackageStringComponent = _loc1_.getComponent(StringComponent.TYPE) as ResourcePackageStringComponent;
         return _loc2_.nameText;
      }
   }
}

