package com.goodgamestudios.galaxy.world.vo.component
{
   import com.goodgamestudios.component.AComponent;
   
   public class WeaponComponent extends AComponent
   {
      
      public static const TYPE:String = "WEAPON";
      
      private var _ammos:Array;
      
      private var _firerate:int;
      
      private var _moduleDamage:int;
      
      public function WeaponComponent()
      {
         super();
         type = TYPE;
      }
      
      public function get ammos() : Array
      {
         return this._ammos;
      }
      
      public function set ammos(param1:Array) : void
      {
         this._ammos = param1;
      }
      
      public function get firerate() : Number
      {
         return this._firerate;
      }
      
      public function set firerate(param1:Number) : void
      {
         this._firerate = param1;
      }
      
      public function get moduleDamage() : int
      {
         return this._moduleDamage;
      }
      
      public function set moduleDamage(param1:int) : void
      {
         this._moduleDamage = param1;
      }
   }
}

