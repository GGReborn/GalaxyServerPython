package com.goodgamestudios.galaxy.world.vo.component
{
   import com.goodgamestudios.component.AComponent;
   
   public class TransportCapacityComponent extends AComponent
   {
      
      public static const TYPE:String = "TRANSPORTCAPACITY";
      
      private var _capacity:int;
      
      public function TransportCapacityComponent()
      {
         super();
         type = TYPE;
      }
      
      public function get capacity() : int
      {
         return this._capacity;
      }
      
      public function set capacity(param1:int) : void
      {
         this._capacity = param1;
      }
   }
}

