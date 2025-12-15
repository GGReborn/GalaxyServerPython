package com.goodgamestudios.galaxy.world.objects.building.states
{
   import com.goodgamestudios.component.AComponent;
   
   public interface IBuildingState
   {
      
      function init() : void;
      
      function destroy() : void;
      
      function update(param1:AComponent) : void;
   }
}

