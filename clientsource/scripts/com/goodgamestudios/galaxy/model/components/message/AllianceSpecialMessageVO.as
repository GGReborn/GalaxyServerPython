package com.goodgamestudios.galaxy.model.components.message
{
   import com.goodgamestudios.galaxy.constants.shared.SharedBalancing;
   import flash.geom.Point;
   
   public class AllianceSpecialMessageVO extends MessageVO
   {
      
      public var allianceID:int;
      
      public var allianceName:int;
      
      public var leaderName:String;
      
      public var allianceDescription:String;
      
      public var memberCount:int;
      
      public var allianceRank:int;
      
      public var fromAllianceMemberName:String;
      
      public var fromAllianceMemberSector:Point;
      
      public var fromAllianceMemberRank:int;
      
      public var fromAllianceMemberXP:int;
      
      public function AllianceSpecialMessageVO()
      {
         super();
      }
      
      public function get fromAllianceMemberLevel() : int
      {
         return SharedBalancing.calcLevelFromXP(this.fromAllianceMemberXP);
      }
   }
}

