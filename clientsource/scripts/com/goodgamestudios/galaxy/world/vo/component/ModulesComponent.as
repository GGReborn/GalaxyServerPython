package com.goodgamestudios.galaxy.world.vo.component
{
   import com.goodgamestudios.component.AComponent;
   
   public class ModulesComponent extends AComponent
   {
      
      public static const TYPE:String = "MODULE";
      
      private var _maxModules:int;
      
      private var _modules:int;
      
      public function ModulesComponent()
      {
         super();
         type = TYPE;
      }
      
      public function get maxModules() : int
      {
         return this._maxModules;
      }
      
      public function set maxModules(param1:int) : void
      {
         this._maxModules = param1;
      }
      
      public function get modules() : int
      {
         return this._modules;
      }
      
      public function set modules(param1:int) : void
      {
         this._modules = param1;
      }
   }
}

