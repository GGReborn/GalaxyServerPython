package com.goodgamestudios.galaxy.world.vo.component
{
   import com.goodgamestudios.component.AComponent;
   
   public class LevelComponent extends AComponent
   {
      
      public static const TYPE:String = "LEVEL";
      
      private var _level:int;
      
      private var _isForLevel:int;
      
      public function LevelComponent()
      {
         super();
         type = TYPE;
      }
      
      public function get isForLevel() : int
      {
         return this._isForLevel;
      }
      
      public function set isForLevel(param1:int) : void
      {
         this._isForLevel = param1;
      }
      
      public function get level() : int
      {
         return this._level;
      }
      
      public function set level(param1:int) : void
      {
         this._level = param1;
      }
   }
}

