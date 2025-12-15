package com.goodgamestudios.galaxy.world.vo.component
{
   import com.goodgamestudios.component.AComponent;
   
   public class ResourceGainComponent extends AComponent
   {
      
      public static const TYPE:String = "RESOURCEGAIN";
      
      private var _gainTitanium:int;
      
      private var _gainSilicon:int;
      
      private var _gainEnergy:int;
      
      private var _size:String;
      
      public function ResourceGainComponent()
      {
         super();
         type = TYPE;
      }
      
      public function get size() : String
      {
         return this._size;
      }
      
      public function set size(param1:String) : void
      {
         this._size = param1;
      }
      
      public function get gainTitan() : int
      {
         return this._gainTitanium;
      }
      
      public function set gainTitan(param1:int) : void
      {
         this._gainTitanium = param1;
      }
      
      public function get gainSilicon() : int
      {
         return this._gainSilicon;
      }
      
      public function set gainSilicon(param1:int) : void
      {
         this._gainSilicon = param1;
      }
      
      public function get gainEnergy() : int
      {
         return this._gainEnergy;
      }
      
      public function set gainEnergy(param1:int) : void
      {
         this._gainEnergy = param1;
      }
   }
}

