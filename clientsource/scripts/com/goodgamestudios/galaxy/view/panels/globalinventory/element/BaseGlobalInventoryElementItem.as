package com.goodgamestudios.galaxy.view.panels.globalinventory.element
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.basic.view.BasicToolTipManager;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.SharedBalancing;
   import com.goodgamestudios.galaxy.controller.commandVO.globalinventory.C2SGlobalInventoryBuySlot;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.globalinventory.elements.ContentVO;
   import com.goodgamestudios.galaxy.model.components.globalinventory.elements.GlobalInventoryContentVO;
   import com.goodgamestudios.galaxy.model.components.globalinventory.elements.IInventoryElement;
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   import com.goodgamestudios.galaxy.view.dialogs.globalinventory.GalaxyGlobalInventoryDeleteDialog;
   import com.goodgamestudios.galaxy.view.dialogs.properties.GalaxyGlobalInventoryDeleteDialogProperties;
   import com.goodgamestudios.galaxy.view.dialogs.standard.GalaxyStandardOkTwoCopiesDialog;
   import com.goodgamestudios.galaxy.view.dialogs.standard.GalaxyUsePremiumTwoCopiesDialog;
   import com.goodgamestudios.galaxy.view.dialogs.standard.properties.GalaxyStandardOkTwoCopiesDialogProperties;
   import com.goodgamestudios.galaxy.view.dialogs.standard.properties.GalaxyUsePremiumTwoCopiesDialogProperties;
   import com.goodgamestudios.textfield.manager.GoodgameTextFieldManager;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   
   public class BaseGlobalInventoryElementItem
   {
      
      protected static const itemGlow:GlowFilter = new GlowFilter(0,1,5,5,1);
      
      protected const MAX_WIDTH:Number = 80;
      
      protected const MAX_HEIGHT:Number = 70;
      
      protected var _inventoryElement:IInventoryElement;
      
      protected var _disp:DisplayObject;
      
      protected var _parent:DisplayObjectContainer;
      
      public function BaseGlobalInventoryElementItem()
      {
         super();
      }
      
      public function addDisp(param1:DisplayObject, param2:DisplayObjectContainer) : void
      {
         this._disp = param1;
         this._parent = param2;
         this._parent.addChild(this._disp);
         this._disp.addEventListener(MouseEvent.CLICK,this.onClick);
         this._disp.addEventListener(MouseEvent.ROLL_OVER,this.onRollOver);
         this._disp.addEventListener(MouseEvent.ROLL_OUT,this.onRollOut);
         this._disp.addEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
         this._disp.addEventListener(MouseEvent.MOUSE_OUT,this.onMouseOut);
      }
      
      protected function onMouseOver(param1:Event) : void
      {
         var _loc2_:String = null;
         if(BasicToolTipManager.TOOLTIP_LABEL in param1.target)
         {
            _loc2_ = param1.target.toolTipText;
            if(_loc2_)
            {
               this.layoutManager.tooltipManager.show(param1.target.toolTipText,param1.target as DisplayObject);
            }
         }
      }
      
      protected function onMouseOut(param1:Event) : void
      {
         if(BasicToolTipManager.TOOLTIP_LABEL in param1.target)
         {
            this.layoutManager.tooltipManager.hide();
         }
      }
      
      public function get x() : Number
      {
         return this._disp.x;
      }
      
      public function get y() : Number
      {
         return this._disp.y;
      }
      
      public function set x(param1:Number) : void
      {
         this._disp.x = param1;
      }
      
      public function set y(param1:Number) : void
      {
         this._disp.y = param1;
      }
      
      public function set width(param1:Number) : void
      {
         this._disp.width = param1;
      }
      
      public function set height(param1:Number) : void
      {
         this._disp.height = param1;
      }
      
      public function get width() : Number
      {
         return this._disp.width;
      }
      
      public function get height() : Number
      {
         return this._disp.height;
      }
      
      public function destroy() : void
      {
         if(this._parent)
         {
            this._parent.removeChild(this._disp);
         }
         if(this._disp)
         {
            this._disp.removeEventListener(MouseEvent.CLICK,this.onClick);
            this._disp.removeEventListener(MouseEvent.ROLL_OVER,this.onRollOver);
            this._disp.removeEventListener(MouseEvent.ROLL_OUT,this.onRollOut);
            this._disp.removeEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
            this._disp.removeEventListener(MouseEvent.MOUSE_OUT,this.onMouseOut);
         }
         this._disp = null;
         this._parent = null;
         this._inventoryElement = null;
      }
      
      public function set content(param1:ContentVO) : void
      {
         this._inventoryElement = (param1 as GlobalInventoryContentVO).inventoryElement;
         this.setSlotStatus();
         this.setDeleteBtn();
         this.renderContent();
      }
      
      private function setDeleteBtn() : void
      {
         if(GalaxyModel.tutorialData.active)
         {
            this.item.btn_delete.enableButton = false;
            this.item.btn_delete.toolTipText = Constants_XML_Ids.TUTORIAL_TT_FOLLOW_INSTRUCTIONS;
         }
         else
         {
            this.item.btn_delete.visible = true;
            this.item.btn_delete.toolTipText = Constants_XML_Ids.INVENTORY_TT_ITEM_DELETE;
         }
      }
      
      private function setSlotStatus() : void
      {
         if(this._inventoryElement.locked)
         {
            this.item.slot_frame.gotoAndStop(1);
            this.item.free_slot_bg.visible = false;
            this.item.slot_closed_bg.visible = true;
            this.item.slot_closed_front.visible = true;
            if(this._inventoryElement.firstLockedElement)
            {
               this.item.slot_frame.gotoAndStop(2);
            }
         }
         else
         {
            this.item.slot_frame.gotoAndStop(1);
            this.item.free_slot_bg.visible = true;
            this.item.slot_closed_bg.visible = false;
            this.item.slot_closed_front.visible = false;
         }
      }
      
      protected function renderContent() : void
      {
         this.item.amount.visible = false;
      }
      
      protected function setAmountText() : void
      {
         var _loc1_:int = 0;
         if(this._inventoryElement)
         {
            _loc1_ = this._inventoryElement.amount;
            this.textFieldManager.saveAndSetText(this.item.amount.txt_amount,GenericTextIds.VALUE_MULTIPLIED,[_loc1_.toString()]);
            this.item.amount.visible = true;
         }
      }
      
      protected function removeClickListener() : void
      {
         this._disp.removeEventListener(MouseEvent.CLICK,this.onClick);
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         if(param1.target == this.item.btn_delete)
         {
            this.onDeleteElement();
            return;
         }
         if(this._inventoryElement.locked == false)
         {
            this.onClickAvtivatedSlot();
         }
         else if(this._inventoryElement.firstLockedElement)
         {
            this.onClickFirstLockedSlot();
         }
         else
         {
            this.onClickLockedSlot();
         }
      }
      
      protected function onRollOver(param1:MouseEvent) : void
      {
         if(this._inventoryElement.locked == false)
         {
            this.onRollOverAcvtivatedSlot();
         }
         else
         {
            this.onRollOverLockedSlot();
         }
      }
      
      private function onDeleteElement() : void
      {
         var _loc1_:GalaxyGlobalInventoryDeleteDialogProperties = null;
         if(this.item.btn_delete.enabled)
         {
            _loc1_ = new GalaxyGlobalInventoryDeleteDialogProperties(this._inventoryElement.index,this.getItemName(),this.createItemAsset());
            this.layoutManager.showDialog(GalaxyGlobalInventoryDeleteDialog.NAME,_loc1_);
         }
      }
      
      protected function onRollOut(param1:MouseEvent) : void
      {
         var _loc2_:String = null;
         if(BasicToolTipManager.TOOLTIP_LABEL in param1.target)
         {
            _loc2_ = param1.target.toolTipText;
            if(_loc2_)
            {
               this.layoutManager.tooltipManager.hide();
            }
         }
      }
      
      protected function onClickAvtivatedSlot() : void
      {
      }
      
      protected function onClickFirstLockedSlot() : void
      {
         if(GalaxyModel.tutorialData.active)
         {
            return;
         }
         var _loc1_:Number = SharedBalancing.calcGlobalInventorySlotPremiumCosts(this._inventoryElement.index);
         var _loc2_:GalaxyUsePremiumTwoCopiesDialogProperties = new GalaxyUsePremiumTwoCopiesDialogProperties(_loc1_,Constants_XML_Ids.REQUEST_TITLE_INVENTORY_SLOT_LOCKED,Constants_XML_Ids.REQUEST_COPY_INVENTORY_SLOT_LOCKED,Constants_XML_Ids.REQUEST_COPY_INVENTORY_SLOT_BUY,this.onBuySlotClick,Constants_XML_Ids.REQUEST_BTN_INVENTORY_SLOT_BUY,null,null,Constants_XML_Ids.REQUEST_TT_INVENTORY_SLOT_BUY);
         this.layoutManager.showDialog(GalaxyUsePremiumTwoCopiesDialog.NAME,_loc2_);
      }
      
      private function onBuySlotClick() : void
      {
         var _loc1_:Object = {"SI":this._inventoryElement.index};
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SGlobalInventoryBuySlot(_loc1_));
      }
      
      protected function onClickLockedSlot() : void
      {
         if(GalaxyModel.tutorialData.active)
         {
            return;
         }
         var _loc1_:GalaxyStandardOkTwoCopiesDialogProperties = new GalaxyStandardOkTwoCopiesDialogProperties(Constants_XML_Ids.ALERT_TITLE_INVENTORY_SLOT_LOCKED,Constants_XML_Ids.ALERT_COPY_INVENTORY_SLOT_LOCKED,Constants_XML_Ids.ALERT_COPY_INVENTORY_SLOT_BUYABLE,null,GenericTextIds.BUTTON_OKAY,null,null,GenericTextIds.BUTTON_OKAY);
         this.layoutManager.showDialog(GalaxyStandardOkTwoCopiesDialog.NAME,_loc1_);
      }
      
      protected function onRollOverLockedSlot() : void
      {
      }
      
      protected function onRollOverAcvtivatedSlot() : void
      {
      }
      
      protected function get item() : GlobalInventorySlot
      {
         return this._disp as GlobalInventorySlot;
      }
      
      protected function get layoutManager() : GalaxyLayoutManager
      {
         return GalaxyLayoutManager.getInstance() as GalaxyLayoutManager;
      }
      
      protected function createItemAsset() : MovieClip
      {
         return null;
      }
      
      protected function get textFieldManager() : GoodgameTextFieldManager
      {
         return GoodgameTextFieldManager.getInstance() as GoodgameTextFieldManager;
      }
      
      protected function getItemName() : String
      {
         return null;
      }
   }
}

