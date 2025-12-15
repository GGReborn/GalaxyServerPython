package com.goodgamestudios.galaxy.view.ingameuicomponents.iso.states
{
   import com.goodgamestudios.galaxy.view.ingameuicomponents.iso.RingMenuBuilding;
   
   public interface IRingMenuState
   {
      
      function init(param1:RingMenuBuilding) : void;
      
      function initComponent() : void;
      
      function destroy() : void;
   }
}

