package com.goodgamestudios.galaxy.view.panels.globalinventory
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_Inventory;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.SharedBalancing;
   import com.goodgamestudios.galaxy.controller.commandVO.globalinventory.C2SGlobalInventoryBuySlot;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.PremiumButtonModel;
   import com.goodgamestudios.galaxy.view.helper.ScrollContainer;
   import com.goodgamestudios.galaxy.view.panels.GalaxyActionPanel;
   import com.goodgamestudios.galaxy.view.panels.GalaxyPanel;
   import com.goodgamestudios.galaxy.view.panels.IGalaxyConflictingPanel;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.events.MouseEvent;
   
   public class GalaxyGlobalInventoryPanel extends GalaxyPanel implements IGalaxyConflictingPanel
   {
      
      public static const NAME:String = "GalaxyGlobalInventoryPanel";
      
      private var galaxyGlobalInventoryList:GalaxyGlobalInventoryList;
      
      private var scrollContainer:ScrollContainer;
      
      private var dragManager:GalaxyInventoryIsoObjectDragManager;
      
      private var premiumButton:PremiumButtonModel;
      
      public function GalaxyGlobalInventoryPanel(param1:DisplayObject)
      {
         super(param1);
         index = PANEL_INDEX_GLOBAL_INVENTORY;
      }
      
      override protected function init() : void
      {
         this.dragManager = new GalaxyInventoryIsoObjectDragManager(this.globalInventoryPanel);
         this.galaxyGlobalInventoryList = new GalaxyGlobalInventoryList(this.globalInventoryPanelLayer.itemLayer);
         this.scrollContainer = new ScrollContainer(238,this.galaxyGlobalInventoryList.disp as DisplayObjectContainer,this.globalInventoryPanelLayer.scrollBarGlobalInventory);
         this.scrollContainer.setButtonToolTips(Constants_XML_Ids.TERMS_TT_SCROLL_UP,Constants_XML_Ids.TERMS_TT_SCROLL_DOWN);
         this.scrollContainer.updateScrollPositionOnContentChange = false;
         textFieldManager.saveAndSetText(this.globalInventoryPanelLayer.txt_title,Constants_XML_Ids.BOTTOMHUD_TT_INVENTORY);
         this.premiumButton = new PremiumButtonModel(this.globalInventoryPanelLayer.btn_premium);
         super.init();
      }
      
      override public function addEventsOnInit() : void
      {
         super.addEventsOnInit();
         GalaxyModel.globalInventory.slotListChanged.add(this.onSlotListChanged);
         GalaxyModel.globalInventory.slotPriceChanged.add(this.onSlotPriceChanged);
         GalaxyModel.globalInventory.slotBuyNotEnoughPremiumSignal.add(this.onSlotBuyNotEnoughPremium);
      }
      
      override public function show() : void
      {
         super.show();
         this.globalInventoryPanel.abortLayer.visible = false;
         layoutManager.hidePanel(GalaxyActionPanel.NAME);
         textFieldManager.saveAndSetText(this.globalInventoryPanelLayer.btn_premium.textField,Constants_XML_Ids.INVENTORY_BTN_SLOT_BUY);
         this.globalInventoryPanelLayer.btn_premium.toolTipText = Constants_XML_Ids.INVENTORY_TT_SLOT_BUY;
         this.globalInventoryPanelLayer.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
         this.globalInventoryPanelLayer.btn_help.toolTipText = GenericTextIds.COMMON_HELP;
         this.globalInventoryPanelLayer.slotAmountBg.toolTipText = Constants_XML_Ids.INVENTORY_TT_SLOTS_INFO;
         this.globalInventoryPanelLayer.txt_slots.mouseEnabled = false;
         this.setSlotSizeText();
         this.galaxyGlobalInventoryList.updateList();
         this.onSlotPriceChanged(GalaxyModel.globalInventory.firstLockedElementIndex);
         this.scrollContainer.fixContentHeight = this.getFixContentHeight();
         this.scrollContainer.setToPosition(0);
         if(GalaxyModel.tutorialData.active)
         {
            GalaxyModel.tutorialData.currentStep.processUserInteraction(this.show);
         }
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         GalaxyModel.globalInventory.dragIsoInventoryObject.add(this.onDragIsoObject);
      }
      
      override public function hide() : void
      {
         super.hide();
         layoutManager.showPanel(GalaxyActionPanel.NAME);
      }
      
      override public function removeEventsOnHide() : void
      {
         GalaxyModel.globalInventory.dragIsoInventoryObject.remove(this.onDragIsoObject);
         super.removeEventsOnHide();
      }
      
      private function onSlotBuyNotEnoughPremium() : void
      {
         this.globalInventoryPanelLayer.btn_premium.enableButton = true;
      }
      
      override public function destroy() : void
      {
         this.premiumButton.destroy();
         this.galaxyGlobalInventoryList.destroy();
         super.destroy();
      }
      
      override public function removeEventsOnDestroy() : void
      {
         GalaxyModel.globalInventory.slotListChanged.remove(this.onSlotListChanged);
         GalaxyModel.globalInventory.slotPriceChanged.remove(this.onSlotPriceChanged);
         GalaxyModel.globalInventory.slotBuyNotEnoughPremiumSignal.remove(this.onSlotBuyNotEnoughPremium);
         super.removeEventsOnDestroy();
      }
      
      private function onSlotPriceChanged(param1:int) : void
      {
         this.premiumButton.premiumCosts = SharedBalancing.calcGlobalInventorySlotPremiumCosts(param1);
      }
      
      private function onDragIsoObject(param1:Object) : void
      {
         this.dragManager.startDrag(param1 as GalaxyWorldObjectVO);
      }
      
      private function onBuySlotClick() : void
      {
         this.globalInventoryPanelLayer.btn_premium.enableButton = false;
         var _loc1_:Object = {"SI":GalaxyModel.globalInventory.firstLockedElementIndex};
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SGlobalInventoryBuySlot(_loc1_));
         this.scrollContainer.setToPosition(100);
      }
      
      private function onSlotListChanged() : void
      {
         this.galaxyGlobalInventoryList.updateList();
         this.globalInventoryPanelLayer.btn_premium.enableButton = true;
         this.setSlotSizeText();
         this.scrollContainer.fixContentHeight = this.getFixContentHeight();
         this.scrollContainer.update(true);
      }
      
      private function getFixContentHeight() : Number
      {
         return Constants_Inventory.BOTTOM_SPACING + (Constants_Inventory.SLOT_ITEM_HEIGHT + Constants_Inventory.SLOT_ITEM_OFFSETY) * Math.ceil(GalaxyModel.globalInventory.slotList.length / Constants_Inventory.SLOTS_PER_ROW);
      }
      
      private function setSlotSizeText() : void
      {
         textFieldManager.setText(this.globalInventoryPanelLayer.txt_slots,GalaxyModel.globalInventory.numOfItems + "/" + GalaxyModel.globalInventory.activatedSlotNum);
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         if(param1.target is BasicStateButton && (param1.target as BasicStateButton).enabled == false)
         {
            return;
         }
         switch(param1.target)
         {
            case this.globalInventoryPanelLayer.btn_close:
               this.hide();
               break;
            case this.globalInventoryPanelLayer.btn_help:
               showSimpleHelpDialog(NAME);
               break;
            case this.globalInventoryPanelLayer.btn_premium:
               this.onBuySlotClick();
         }
      }
      
      override public function updatePosition() : void
      {
         if(Boolean(disp) && Boolean(disp.stage))
         {
            super.updatePosition();
            disp.x = disp.stage.stageWidth * 0.5;
            disp.y = disp.stage.stageHeight;
         }
      }
      
      public function get blockRingMenu() : Boolean
      {
         return false;
      }
      
      private function get globalInventoryPanelLayer() : GlobalInventoryLayer
      {
         return this.globalInventoryPanel.panelLayer;
      }
      
      private function get globalInventoryPanel() : GlobalInventoryPanel
      {
         return disp as GlobalInventoryPanel;
      }
   }
}

