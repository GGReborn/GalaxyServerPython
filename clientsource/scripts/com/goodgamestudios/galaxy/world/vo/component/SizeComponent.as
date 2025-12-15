package com.goodgamestudios.galaxy.world.vo.component
{
   import com.goodgamestudios.component.AComponent;
   
   public class SizeComponent extends AComponent
   {
      
      public static const TYPE:String = "SIZE";
      
      private var _size:int;
      
      public function SizeComponent()
      {
         super();
         type = TYPE;
      }
      
      public function get size() : int
      {
         return this._size;
      }
      
      public function set size(param1:int) : void
      {
         this._size = param1;
      }
   }
}

