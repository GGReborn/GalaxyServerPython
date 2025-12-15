package com.goodgamestudios.galaxy.model.components.ingameevents.interfaces
{
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   
   public interface IIsoIngameEventProxy
   {
      
      function createEventObjectVO() : void;
      
      function removeEventObjectVO() : void;
      
      function get eventObjectVO() : GalaxyWorldObjectVO;
      
      function get isVisibleInOtherStations() : Boolean;
      
      function get isVisibleInOutposts() : Boolean;
      
      function get isStaticObject() : Boolean;
   }
}

