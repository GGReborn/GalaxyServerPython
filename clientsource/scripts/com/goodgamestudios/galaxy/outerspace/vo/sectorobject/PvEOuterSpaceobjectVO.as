package com.goodgamestudios.galaxy.outerspace.vo.sectorobject
{
   import com.goodgamestudios.galaxy.factories.PVEStationNameGenerator;
   import com.goodgamestudios.galaxy.outerspace.vo.InteractiveOuterSpaceObjectVO;
   
   public class PvEOuterSpaceobjectVO extends InteractiveOuterSpaceObjectVO
   {
      
      public function PvEOuterSpaceobjectVO()
      {
         super();
         name = "PvE";
         group = "OuterSpaceObject";
      }
      
      override public function updateVE() : void
      {
         if(!stationNameString || stationNameString == "")
         {
            stationNameString = PVEStationNameGenerator.instance().getName(objectID,ownerLevel);
         }
         super.updateVE();
      }
      
      override public function get canBeVisited() : Boolean
      {
         return true;
      }
   }
}

