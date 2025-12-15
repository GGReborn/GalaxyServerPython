package com.goodgamestudios.galaxy.model.components.ingameevents.interfaces
{
   import com.goodgamestudios.galaxy.model.components.quest.RewardVO;
   
   public interface IBaseIngameEventProxy
   {
      
      function get rewardList() : Vector.<RewardVO>;
      
      function get eventType() : String;
      
      function get eventID() : int;
      
      function get eventDuration() : Number;
      
      function get dialogName() : String;
      
      function setup() : void;
      
      function parseBaseEventData(param1:Object) : void;
      
      function parseSpecificEventData(param1:Object) : void;
      
      function activateEvent() : void;
      
      function finishEvent() : void;
      
      function showEventPanel() : void;
      
      function isActive() : Boolean;
      
      function isDone() : Boolean;
      
      function update(param1:Number) : void;
   }
}

