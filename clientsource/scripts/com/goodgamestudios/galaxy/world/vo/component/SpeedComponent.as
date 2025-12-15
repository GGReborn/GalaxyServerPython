package com.goodgamestudios.galaxy.world.vo.component
{
   import com.goodgamestudios.component.AComponent;
   
   public class SpeedComponent extends AComponent
   {
      
      public static const TYPE:String = "SPEED";
      
      private var _speed:int;
      
      private var modification:int = 1;
      
      public function SpeedComponent()
      {
         super();
         type = TYPE;
      }
      
      public function get speed() : int
      {
         return this._speed * this.modification;
      }
      
      public function set speed(param1:int) : void
      {
         this._speed = param1;
      }
      
      override public function subscripeToMessageManager() : void
      {
      }
      
      override public function unsubscripeFromMessageManager() : void
      {
      }
   }
}

