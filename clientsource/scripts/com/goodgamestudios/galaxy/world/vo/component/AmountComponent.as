package com.goodgamestudios.galaxy.world.vo.component
{
   import com.goodgamestudios.component.AComponent;
   
   public class AmountComponent extends AComponent
   {
      
      public static const TYPE:String = "AMOUNT";
      
      private var _amount:int;
      
      public function AmountComponent()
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
   }
}

