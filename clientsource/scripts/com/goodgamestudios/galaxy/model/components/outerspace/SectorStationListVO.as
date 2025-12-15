package com.goodgamestudios.galaxy.model.components.outerspace
{
   public class SectorStationListVO
   {
      
      public var x:int;
      
      public var y:int;
      
      public var id:int;
      
      public var playerID:int;
      
      public var playerName:String;
      
      public var playerLevel:int;
      
      public var allianceID:int = -1;
      
      public var allianceRank:int;
      
      public var allianceName:String = "";
      
      public var faction:int;
      
      public var stationName:String;
      
      public var attacksDone:Number = 0;
      
      public var attacksDefended:Number = 0;
      
      public function SectorStationListVO()
      {
         super();
      }
   }
}

