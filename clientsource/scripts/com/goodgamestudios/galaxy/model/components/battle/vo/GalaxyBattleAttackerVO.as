package com.goodgamestudios.galaxy.model.components.battle.vo
{
   import com.goodgamestudios.galaxy.constants.Constants_Outerspace;
   
   public class GalaxyBattleAttackerVO
   {
      
      public var attackerId:int = -1;
      
      public var attackerName:String;
      
      public var level:int;
      
      public var allianceName:String;
      
      public var factionId:int;
      
      public var baseLocationX:Number;
      
      public var baseLocationY:Number;
      
      public var attackerBaseName:String;
      
      public function GalaxyBattleAttackerVO()
      {
         super();
      }
      
      public function get battleInStation() : Boolean
      {
         return this.attackerId > 0;
      }
      
      public function get sector() : String
      {
         return Constants_Outerspace.getSectorNameByStationPosition(this.baseLocationX,this.baseLocationY);
      }
   }
}

