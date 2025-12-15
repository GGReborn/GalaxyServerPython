package com.goodgamestudios.galaxy.world.vo.component
{
   import com.goodgamestudios.component.AComponent;
   
   public class StorageComponent extends AComponent
   {
      
      public static const TYPE:String = "Storage";
      
      private var _capacity:Number;
      
      private var _storageType:String;
      
      public function StorageComponent()
      {
         super();
         type = TYPE;
      }
      
      public function get capacity() : Number
      {
         return this._capacity;
      }
      
      public function set capacity(param1:Number) : void
      {
         this._capacity = param1;
      }
      
      public function get storageType() : String
      {
         return this._storageType;
      }
      
      public function set storageType(param1:String) : void
      {
         this._storageType = param1;
      }
   }
}

