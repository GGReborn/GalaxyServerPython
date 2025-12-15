package com.goodgamestudios.galaxy.world.vo.component
{
   import com.goodgamestudios.component.AComponent;
   
   public class FightComponent extends AComponent
   {
      
      public static const TYPE:String = "FIGHT";
      
      private var _isResumingFight:Boolean;
      
      public function FightComponent()
      {
         super();
         type = TYPE;
      }
      
      public function get alreadyPorted() : Boolean
      {
         return this._isResumingFight;
      }
      
      public function set alreadyPorted(param1:Boolean) : void
      {
         this._isResumingFight = param1;
      }
   }
}

