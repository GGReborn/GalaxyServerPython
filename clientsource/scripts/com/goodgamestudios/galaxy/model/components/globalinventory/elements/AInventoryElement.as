package com.goodgamestudios.galaxy.model.components.globalinventory.elements
{
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.InventoryComponent;
   import flash.display.DisplayObject;
   
   public class AInventoryElement
   {
      
      protected var wodID:int;
      
      private var _index:int;
      
      private var _locked:Boolean;
      
      private var _firstLockedElement:Boolean;
      
      private var _element:GalaxyWorldObjectVO;
      
      public function AInventoryElement()
      {
         super();
      }
      
      public function set index(param1:int) : void
      {
         this._index = param1;
      }
      
      public function set element(param1:GalaxyWorldObjectVO) : void
      {
         this._element = param1;
      }
      
      public function get element() : GalaxyWorldObjectVO
      {
         return this._element;
      }
      
      public function get amount() : int
      {
         if(this.element)
         {
            return (this.element.getComponent(InventoryComponent.TYPE) as InventoryComponent).amount;
         }
         return 0;
      }
      
      public function set amount(param1:int) : void
      {
         if(this.element)
         {
            (this.element.getComponent(InventoryComponent.TYPE) as InventoryComponent).amount = param1;
         }
      }
      
      public function get index() : int
      {
         return this._index;
      }
      
      public function set locked(param1:Boolean) : void
      {
         if(!param1)
         {
            this._firstLockedElement = false;
         }
         this._locked = param1;
      }
      
      public function get locked() : Boolean
      {
         return this._locked;
      }
      
      public function get firstLockedElement() : Boolean
      {
         return this._firstLockedElement;
      }
      
      public function set firstLockedElement(param1:Boolean) : void
      {
         this._firstLockedElement = param1;
      }
      
      public function createDisp() : DisplayObject
      {
         return new GlobalInventorySlot();
      }
      
      public function destroy() : void
      {
         if(this._element)
         {
            this._element.destroy();
            this._element = null;
         }
      }
   }
}

