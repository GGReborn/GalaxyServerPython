package com.goodgamestudios.galaxy.world.vo.component
{
   import com.goodgamestudios.component.AComponent;
   
   public class XPComponent extends AComponent
   {
      
      public static const TYPE:String = "XP";
      
      private var _xp:int;
      
      public function XPComponent()
      {
         super();
         type = TYPE;
      }
      
      public function get xp() : int
      {
         return this._xp;
      }
      
      public function set xp(param1:int) : void
      {
         this._xp = param1;
      }
   }
}

