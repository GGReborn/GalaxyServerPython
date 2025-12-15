package com.goodgamestudios.galaxy.world.vo.component
{
   import com.goodgamestudios.component.AComponent;
   
   public class InventoryComponent extends AComponent
   {
      
      public static const TYPE:String = "Inventory";
      
      public var slotIndex:int;
      
      private var _amount:int;
      
      public function InventoryComponent()
      {
         super();
         type = TYPE;
      }
      
      public function get amount() : int
      {
         return this._amount;
      }
      
      public function set amount(param1:int) : void
      {
         this._amount = param1;
      }
      
      public function get isStored() : Boolean
      {
         return this.amount > 0;
      }
   }
}

