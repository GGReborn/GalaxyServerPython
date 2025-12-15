package com.goodgamestudios.galaxy.world.objects.building.states
{
   import com.goodgamestudios.galaxy.world.objects.building.basic.BasicBuilding;
   import flash.utils.getTimer;
   
   public class ToRemoveState extends ABuildingState
   {
      
      public function ToRemoveState(param1:BasicBuilding)
      {
         super(param1);
         param1.die(getTimer());
      }
   }
}

