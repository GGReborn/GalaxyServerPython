package com.goodgamestudios.ui.combobox
{
   import avmplus.getQualifiedClassName;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.events.MouseEvent;
   import flash.utils.getDefinitionByName;
   
   public class ComboBoxComponent
   {
      
      protected var collapsedBackground:IComboBoxCollapsedBackground;
      
      protected var expandedBackground:IComboBoxExpandedBackground;
      
      protected var comboBoxButton:IComboBoxButton;
      
      private var _selectedItem:IComboBoxItem;
      
      private var graphicalElements:Vector.<IComboBoxElement>;
      
      private var selectedItemHolder:DisplayObjectContainer;
      
      private var listItemHolder:DisplayObjectContainer;
      
      private var _items:Vector.<IComboBoxItem>;
      
      private var _itemListWidth:int;
      
      private var _itemListHeight:Number;
      
      private var _selectedItemHeight:Number;
      
      private var selectedItemOffsetX:int;
      
      private var selectedItemOffsetY:int;
      
      private var itemOffsetX:int;
      
      private var itemOffsetY:int;
      
      public function ComboBoxComponent()
      {
         super();
         this._items = new Vector.<IComboBoxItem>();
         this.graphicalElements = new Vector.<IComboBoxElement>();
         this.selectedItemOffsetX = 0;
         this.selectedItemOffsetY = 0;
         this.itemOffsetX = 0;
         this.itemOffsetY = 0;
      }
      
      public function setSelectedItemHolder(param1:DisplayObjectContainer) : void
      {
         this.selectedItemHolder = param1;
      }
      
      public function setListItemHolder(param1:DisplayObjectContainer) : void
      {
         this.listItemHolder = param1;
      }
      
      public function addCollapsedBackground(param1:IComboBoxCollapsedBackground) : void
      {
         this.removeElementFromGraphicalElements(this.collapsedBackground);
         this.collapsedBackground = param1;
         this.selectedItemHolder.addChild(param1.disp);
         this.addElementToGraphicalElements(this.collapsedBackground);
      }
      
      public function addExpandedBackground(param1:IComboBoxExpandedBackground, param2:Boolean = true) : void
      {
         this.removeElementFromGraphicalElements(this.expandedBackground);
         this.expandedBackground = param1;
         this.expandedBackground.isScalable = param2;
         this.listItemHolder.addChild(param1.disp);
         this.addElementToGraphicalElements(this.expandedBackground);
      }
      
      public function addButton(param1:IComboBoxButton) : void
      {
         this.removeElementFromGraphicalElements(this.comboBoxButton);
         this.comboBoxButton = param1;
         this.comboBoxButton.buttonClickSignal.add(this._onButtonClick);
         this.selectedItemHolder.addChild(this.comboBoxButton.disp);
      }
      
      public function addItem(param1:IComboBoxItem) : void
      {
         param1.listItemClickSignal.add(this.onListItemClick);
         this._items.push(param1);
         this.addElementToGraphicalElements(param1);
         if(!this._selectedItem)
         {
            this.setSelectedState(param1.className);
         }
      }
      
      public function removeItem(param1:IComboBoxItem) : void
      {
         if(param1 == this._selectedItem)
         {
            this.removeSelectedItem(param1);
            if(this._items[0] != null)
            {
               this.setSelectedState(this._items[0].className);
            }
         }
         else
         {
            this.removeElementFromGraphicalElements(param1);
         }
      }
      
      public function removeSelectedItem(param1:IComboBoxItem) : void
      {
         if(param1 == null)
         {
            return;
         }
         this.removeElementFromGraphicalElements(param1);
         this._selectedItem = null;
      }
      
      public function setToDefault(param1:Boolean = false) : void
      {
         this.setSelectedState(getQualifiedClassName(this._items[0]));
      }
      
      protected function setSelectedItemOffset(param1:int = 0, param2:int = 0) : void
      {
         this.selectedItemOffsetX = param1;
         this.selectedItemOffsetY = param2;
      }
      
      protected function setItemOffset(param1:int = 0, param2:int = 0) : void
      {
         this.itemOffsetX = param1;
         this.itemOffsetY = param2;
      }
      
      protected function setSelectedState(param1:String) : void
      {
         this.removeSelectedItem(this._selectedItem);
         this._selectedItem = new (getDefinitionByName(param1) as Class)();
         this._selectedItem.selectedItemClickSignal.add(this.onSelectedItemClick);
         this.selectedItemHolder.addChild(this._selectedItem.disp);
         this.addElementToGraphicalElements(this._selectedItem);
         this._selectedItemHeight = this._selectedItem.height;
         this._selectedItem.x = this.selectedItemOffsetX;
         this._selectedItem.y = this.selectedItemOffsetY;
         this._selectedItem.select();
      }
      
      private function onStageMouseClick(param1:MouseEvent) : void
      {
         if(!(this.comboBoxButton.disp as DisplayObjectContainer).contains(param1.target as DisplayObject))
         {
            this.setItemListVisibility(false);
         }
      }
      
      private function onSelectedItemClick() : void
      {
         this.setItemListVisibility(!this.listItemHolder.visible);
      }
      
      private function onListItemClick(param1:String) : void
      {
         this.setSelectedState(param1);
         this.setItemListVisibility(false);
      }
      
      private function _onButtonClick() : void
      {
         this.setItemListVisibility(!this.listItemHolder.visible);
      }
      
      private function setItemListVisibility(param1:Boolean) : void
      {
         this.listItemHolder.visible = param1;
         if(this.listItemHolder.visible)
         {
            this.listItemHolder.stage.addEventListener(MouseEvent.CLICK,this.onStageMouseClick,false);
         }
         else
         {
            this.listItemHolder.stage.removeEventListener(MouseEvent.CLICK,this.onStageMouseClick);
         }
      }
      
      public function arrangeItems() : void
      {
         this._itemListWidth = 0;
         this._itemListHeight = 0;
         var _loc1_:int = 0;
         while(_loc1_ < this._items.length)
         {
            if(this._items[_loc1_] != this._selectedItem)
            {
               this.listItemHolder.addChild(this._items[_loc1_].disp);
               this._itemListHeight += this._items[_loc1_].height;
               this._items[_loc1_].x = this.itemOffsetX;
               this._items[_loc1_].y = this.itemOffsetY;
               if(_loc1_ != 0)
               {
                  this._items[_loc1_].y = this._items[_loc1_ - 1].y + this._items[_loc1_ - 1].height;
               }
               this._itemListWidth = Math.max(this._itemListWidth,this.items[_loc1_].width);
            }
            _loc1_++;
         }
         this.expandedBackground.setSize(this._itemListWidth,this._itemListHeight);
         this.setItemListVisibility(false);
      }
      
      private function addElementToGraphicalElements(param1:IComboBoxElement) : void
      {
         this.graphicalElements.push(param1);
      }
      
      private function removeElementFromGraphicalElements(param1:IComboBoxElement) : void
      {
         var _loc2_:int = 0;
         while(_loc2_ < this.graphicalElements.length)
         {
            if(this.graphicalElements[_loc2_] == param1)
            {
               this.graphicalElements[_loc2_].destroy();
               this.graphicalElements[_loc2_].disp.parent.removeChild(this.graphicalElements[_loc2_].disp);
               this.graphicalElements.splice(_loc2_,1);
               break;
            }
            _loc2_++;
         }
      }
      
      public function destroy() : void
      {
         if(Boolean(this.listItemHolder) && Boolean(this.listItemHolder.stage))
         {
            this.listItemHolder.stage.removeEventListener(MouseEvent.CLICK,this.onStageMouseClick);
         }
         this.removeSelectedItem(this._selectedItem);
         while(this.graphicalElements.length != 0)
         {
            this.graphicalElements[0].destroy();
            this.graphicalElements.splice(0,1);
         }
      }
      
      public function get itemListHeight() : Number
      {
         return this._itemListHeight;
      }
      
      public function get selectedItem() : IComboBoxItem
      {
         return this._selectedItem;
      }
      
      public function get items() : Vector.<IComboBoxItem>
      {
         return this._items;
      }
   }
}

