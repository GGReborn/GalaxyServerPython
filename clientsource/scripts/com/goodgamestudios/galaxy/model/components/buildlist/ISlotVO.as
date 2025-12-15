package com.goodgamestudios.galaxy.model.components.buildlist
{
   public interface ISlotVO
   {
      
      function fillFromParamObj(param1:Object) : void;
      
      function get isFree() : Boolean;
      
      function get isLocked() : Boolean;
      
      function get lockTimestamp() : Number;
      
      function get timeTillLocked() : int;
      
      function get pos() : int;
      
      function set pos(param1:int) : void;
      
      function get isAlwaysUnlocked() : Boolean;
   }
}

