package com.goodgamestudios.galaxy.world.vo.component
{
   import com.goodgamestudios.component.AComponent;
   
   public class PortalComponent extends AComponent
   {
      
      public static const TYPE:String = "Portal";
      
      private var _travelCosts:int;
      
      public function PortalComponent()
      {
         super();
         type = TYPE;
      }
      
      public function get travelCosts() : int
      {
         return this._travelCosts;
      }
      
      public function set travelCosts(param1:int) : void
      {
         this._travelCosts = param1;
      }
   }
}

