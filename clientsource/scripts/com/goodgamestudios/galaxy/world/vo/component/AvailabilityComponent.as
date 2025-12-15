package com.goodgamestudios.galaxy.world.vo.component
{
   import com.goodgamestudios.component.AComponent;
   
   public class AvailabilityComponent extends AComponent
   {
      
      public static const TYPE:String = "AVAILABILITY";
      
      private var _worldIDs:Array;
      
      private var _event:int;
      
      private var _onlyInMainBase:Boolean;
      
      private var _hasToBeResearched:Boolean;
      
      public function AvailabilityComponent()
      {
         super();
         type = TYPE;
      }
      
      public function get event() : int
      {
         return this._event;
      }
      
      public function set event(param1:int) : void
      {
         this._event = param1;
      }
      
      public function isItemAvalibleByEvent() : Boolean
      {
         return true;
      }
      
      public function get worldIDs() : Array
      {
         return this._worldIDs;
      }
      
      public function set worldIDs(param1:Array) : void
      {
         this._worldIDs = param1;
      }
      
      public function get onlyInMainBase() : Boolean
      {
         return this._onlyInMainBase;
      }
      
      public function set onlyInMainBase(param1:Boolean) : void
      {
         this._onlyInMainBase = param1;
      }
      
      public function get hasToBeResearched() : Boolean
      {
         return this._hasToBeResearched;
      }
      
      public function set hasToBeResearched(param1:Boolean) : void
      {
         this._hasToBeResearched = param1;
      }
   }
}

