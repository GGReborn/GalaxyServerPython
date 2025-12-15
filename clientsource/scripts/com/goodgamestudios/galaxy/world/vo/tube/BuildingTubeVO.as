package com.goodgamestudios.galaxy.world.vo.tube
{
   public class BuildingTubeVO extends BasicTubeVO
   {
      
      public var betweenTiles:Boolean;
      
      public var directionLeft:Boolean;
      
      public function BuildingTubeVO()
      {
         super();
         name = "Building";
         type = "";
      }
   }
}

