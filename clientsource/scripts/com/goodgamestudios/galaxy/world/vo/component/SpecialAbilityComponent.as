package com.goodgamestudios.galaxy.world.vo.component
{
   import com.goodgamestudios.component.AComponent;
   
   public class SpecialAbilityComponent extends AComponent
   {
      
      public static const TYPE:String = "SPECIALABILITY";
      
      public static const ABILITY_AUTORELOAD:String = "autoReload";
      
      private var _ability:String;
      
      public function SpecialAbilityComponent()
      {
         super();
         type = TYPE;
      }
      
      public function get ability() : String
      {
         return this._ability;
      }
      
      public function set ability(param1:String) : void
      {
         this._ability = param1;
      }
   }
}

