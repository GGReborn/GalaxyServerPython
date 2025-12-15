package com.goodgamestudios.galaxy.view.panels.globalinventory.element
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.basic.view.BasicCustomCursor;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.SharedBalancing;
   import com.goodgamestudios.galaxy.controller.commandVO.globalinventory.C2SGlobalInventoryBuySlot;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.tooltip.GalaxyTooltipVO;
   import com.goodgamestudios.galaxy.view.dialogs.standard.GalaxyStandardOkDialog;
   import com.goodgamestudios.galaxy.view.dialogs.standard.GalaxyUsePremiumDialog;
   import com.goodgamestudios.galaxy.view.dialogs.standard.properties.GalaxyStandardOkDialogProperties;
   import com.goodgamestudios.galaxy.view.dialogs.standard.properties.GalaxyUsePremiumDialogProperties;
   import com.goodgamestudios.galaxy.view.scrollList.IItemRender;
   import com.goodgamestudios.galaxy.view.tooltips.GalaxyDynamicElementTooltip;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementSingleText;
   import com.goodgamestudios.galaxy.view.tooltips.elements.IDynamicToolTipElement;
   import com.goodgamestudios.galaxy.view.tooltips.properties.GalaxyDynamicElementTooltipProperties;
   import flash.events.MouseEvent;
   
   public class EmptySlotGlobalInventoryElementItem extends BaseGlobalInventoryElementItem implements IItemRender
   {
      
      public function EmptySlotGlobalInventoryElementItem()
      {
         super();
      }
      
      override protected function renderContent() : void
      {
         super.renderContent();
         item.btn_delete.visible = false;
         item.icon_lock.visible = false;
         textFieldManager.setText(item.txt_name,"");
      }
      
      override protected function onClickFirstLockedSlot() : void
      {
         if(GalaxyModel.tutorialData.active)
         {
            return;
         }
         var _loc1_:Number = SharedBalancing.calcGlobalInventorySlotPremiumCosts(_inventoryElement.index);
         var _loc2_:GalaxyUsePremiumDialogProperties = new GalaxyUsePremiumDialogProperties(_loc1_,Constants_XML_Ids.REQUEST_TITLE_INVENTORY_SLOT_LOCKED,Constants_XML_Ids.REQUEST_COPY_INVENTORY_SLOT_BUY,this.onBuySlotClick,Constants_XML_Ids.REQUEST_BTN_INVENTORY_SLOT_BUY,null,Constants_XML_Ids.REQUEST_TT_INVENTORY_SLOT_BUY);
         layoutManager.showDialog(GalaxyUsePremiumDialog.NAME,_loc2_);
      }
      
      override protected function onClickLockedSlot() : void
      {
         if(GalaxyModel.tutorialData.active)
         {
            return;
         }
         var _loc1_:GalaxyStandardOkDialogProperties = new GalaxyStandardOkDialogProperties(Constants_XML_Ids.ALERT_TITLE_INVENTORY_SLOT_LOCKED,Constants_XML_Ids.ALERT_COPY_INVENTORY_SLOT_BUYABLE,null,GenericTextIds.BUTTON_OKAY,null,GenericTextIds.BUTTON_OKAY);
         layoutManager.showDialog(GalaxyStandardOkDialog.NAME,_loc1_);
      }
      
      private function onBuySlotClick() : void
      {
         var _loc1_:Object = {"SI":_inventoryElement.index};
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SGlobalInventoryBuySlot(_loc1_));
      }
      
      override protected function onRollOut(param1:MouseEvent) : void
      {
         layoutManager.tooltipManager.hideAdvancedTooltip();
         super.onRollOut(param1);
      }
      
      override protected function onRollOverLockedSlot() : void
      {
         var _loc1_:GalaxyTooltipVO = new GalaxyTooltipVO();
         _loc1_.advancedTooltipID = GalaxyDynamicElementTooltip.NAME;
         _loc1_.cursorStyle = BasicCustomCursor.CURSOR_HAND;
         var _loc2_:Vector.<IDynamicToolTipElement> = new Vector.<IDynamicToolTipElement>();
         _loc2_.push(new DynamicToolTipElementSingleText(Constants_XML_Ids.INVENTORY_TT_SLOT_LOCKED));
         _loc1_.advancedTooltipProperties = new GalaxyDynamicElementTooltipProperties(_loc2_);
         layoutManager.tooltipManager.showAdvancedTooltip(_loc1_,_disp);
      }
   }
}

