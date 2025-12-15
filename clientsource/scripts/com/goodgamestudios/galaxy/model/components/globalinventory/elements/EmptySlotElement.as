package com.goodgamestudios.galaxy.model.components.globalinventory.elements
{
   import com.goodgamestudios.galaxy.view.panels.globalinventory.element.EmptySlotGlobalInventoryElementItem;
   import com.goodgamestudios.galaxy.view.scrollList.IItemRender;
   
   public class EmptySlotElement extends AInventoryElement implements IInventoryElement
   {
      
      public function EmptySlotElement()
      {
         super();
      }
      
      public function createElement(param1:int) : void
      {
      }
      
      public function get itemRender() : IItemRender
      {
         return new EmptySlotGlobalInventoryElementItem();
      }
   }
}

