package com.goodgamestudios.galaxy.world.vo.component
{
   import com.goodgamestudios.component.AComponent;
   
   public class ProductionComponent extends AComponent
   {
      
      public static const TYPE:String = "Production";
      
      private var _resourceType:String;
      
      private var _production:int;
      
      private var _queueLimit:int;
      
      public function ProductionComponent()
      {
         super();
         type = TYPE;
      }
      
      public function get production() : int
      {
         return this._production;
      }
      
      public function set production(param1:int) : void
      {
         this._production = param1;
      }
      
      public function get resourceType() : String
      {
         return this._resourceType;
      }
      
      public function set resourceType(param1:String) : void
      {
         this._resourceType = param1;
      }
      
      public function get queueLimit() : int
      {
         return this._queueLimit;
      }
      
      public function set queueLimit(param1:int) : void
      {
         this._queueLimit = param1;
      }
   }
}

