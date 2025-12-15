package com.goodgamestudios.galaxy.model.components.buildlist
{
   public interface IBuildList
   {
      
      function get numOfSlots() : int;
      
      function getSlotByArrayPos(param1:int) : ISlotVO;
      
      function allSlotsBought() : Boolean;
      
      function playerCanBuyNextSlot() : Boolean;
      
      function get hasFreeSlots() : Boolean;
      
      function get useableSlots() : int;
      
      function get slotsInUse() : int;
      
      function parseList(param1:Array) : void;
      
      function get slotsArray() : Array;
      
      function switchSlots(param1:int, param2:int) : void;
   }
}

